From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] argocd: update gitCommit
Date: Fri, 24 Dec 2021 01:06:04 +0000
Message-ID: <151934.patch.668cc2b160e2@nixpkgs.nixlore.dev>
In-Reply-To: <151934@nixpkgs.nixlore.dev>
References: <151934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151934/commits/668cc2b160e2736309dd7ee9ecc85536ab6892f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/argocd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
index 732bea9788e4..c937c8414717 100644
--- a/pkgs/applications/networking/cluster/argocd/default.nix
+++ b/pkgs/applications/networking/cluster/argocd/default.nix
@@ -3,7 +3,7 @@
 buildGoModule rec {
   pname = "argocd";
   version = "2.2.1";
-  commit = "6da92a8e8103ce4145bb0fe2b7e952be79c9ff0a";
+  commit = "122ecefc3abfe8b691a08d9f3cecf9a170cc8c37";
   tag = "v${version}";
 
   src = fetchFromGitHub {
