From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] argocd: update gitCommit
Date: Tue, 11 Jan 2022 01:11:46 +0000
Message-ID: <154369.patch.77f6728a0760@nixpkgs.nixlore.dev>
In-Reply-To: <154369@nixpkgs.nixlore.dev>
References: <154369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154369/commits/77f6728a07609736bdac1ce64fb158b6a2189715
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/argocd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
index 37cffc04c258..6d1cfa4f739a 100644
--- a/pkgs/applications/networking/cluster/argocd/default.nix
+++ b/pkgs/applications/networking/cluster/argocd/default.nix
@@ -3,7 +3,7 @@
 buildGoModule rec {
   pname = "argocd";
   version = "2.2.2";
-  commit = "122ecefc3abfe8b691a08d9f3cecf9a170cc8c37";
+  commit = "03b17e0233e64787ffb5fcf65c740cc2a20822ba";
   tag = "v${version}";
 
   src = fetchFromGitHub {
