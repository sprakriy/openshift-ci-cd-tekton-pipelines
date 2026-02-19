# This is the "Shared Workspace" in OpenShift Lingo
provider "kubernetes" {
  config_path = "~/.kube/config"
  config_context = "k3d-mycluster"
  # Add this to stop the "Rate Limiter" and "Deadline" errors
  retry_adaptive = true
}
resource "kubernetes_persistent_volume_claim_v1" "landing_zone" {
  metadata {
    name      = "tf-landing-zone"
    namespace = "openshift-infra-automation"
    labels = {
      "tekton.dev/member-of" = "terraform-pipeline"
    }
  }
  spec {
    access_modes = ["ReadWriteOnce"]
    resources {
      requests = {
        storage = "1Gi"
      }
    }
    # In k3d, 'local-path' is the default. In OCP, it's usually 'thin' or 'gp2'.
    storage_class_name = "local-path" 
  }
}