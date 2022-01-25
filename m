From: =?utf-8?q?M=C3=A1rk_S=C3=A1gi-Kaz=C3=A1r?= <sagikazarmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/cluster/helm/default.nix
Date: Tue, 25 Jan 2022 17:17:08 +0000
Message-ID: <156736.patch.1f5891a700b1@nixpkgs.nixlore.dev>
In-Reply-To: <156736@nixpkgs.nixlore.dev>
References: <156736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156736/commits/1f5891a700b11ee9afa07074395e1e30799bf392
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bobby Rong <rjl931189261@126.com>
---
 pkgs/applications/networking/cluster/helm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
index 7722f70bdf45..2d9545bc13aa 100644
--- a/pkgs/applications/networking/cluster/helm/default.nix
+++ b/pkgs/applications/networking/cluster/helm/default.nix
@@ -3,7 +3,7 @@
 buildGo117Module rec {
   pname = "helm";
   version = "3.8.0";
-  gitCommit = "663a896f4a815053445eec4153677ddc24a0a361";
+  gitCommit = "d14138609b01886f544b2025f5000351c9eb092e";
 
   src = fetchFromGitHub {
     owner = "helm";
