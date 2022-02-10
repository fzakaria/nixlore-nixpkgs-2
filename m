From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] argocd: update gitCommit
Date: Thu, 10 Feb 2022 19:14:14 +0000
Message-ID: <159010.patch.1def8c952d40@nixpkgs.nixlore.dev>
In-Reply-To: <159010@nixpkgs.nixlore.dev>
References: <159010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159010/commits/1def8c952d40452e3a2f0e9ac664b6f53817cd27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/argocd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
index 479170796b5c..360d566009d4 100644
--- a/pkgs/applications/networking/cluster/argocd/default.nix
+++ b/pkgs/applications/networking/cluster/argocd/default.nix
@@ -3,7 +3,7 @@
 buildGoModule rec {
   pname = "argocd";
   version = "2.2.5";
-  commit = "afbd59ba636cfd999fe6ead8a84323413882e230";
+  commit = "8f981ccfcf942a9eb00bc466649f8499ba0455f5";
   tag = "v${version}";
 
   src = fetchFromGitHub {
