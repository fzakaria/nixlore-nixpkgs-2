From: "Bryan A. S" <53131727+bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argocd: add myself as maintainer
Date: Fri, 12 Nov 2021 02:06:52 +0000
Message-ID: <145575.patch.41d9a2e4970b@nixpkgs.nixlore.dev>
In-Reply-To: <145575@nixpkgs.nixlore.dev>
References: <145575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145575/commits/41d9a2e4970b79f1037ad0e40d2ea3ec9956df68
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/argocd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
index 3eddad8c823c..38b6467857b8 100644
--- a/pkgs/applications/networking/cluster/argocd/default.nix
+++ b/pkgs/applications/networking/cluster/argocd/default.nix
@@ -69,6 +69,6 @@ buildGoModule rec {
     downloadPage = "https://github.com/argoproj/argo-cd";
     homepage = "https://argo-cd.readthedocs.io/en/stable/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ shahrukh330 ];
+    maintainers = with maintainers; [ shahrukh330 bryanasdev000 ];
   };
 }
