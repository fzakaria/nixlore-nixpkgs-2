From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goreleaser: 1.12.2 -> 1.12.3
Date: Fri, 21 Oct 2022 21:16:30 +0000
Message-ID: <197119.patch.9fb00cb33198@nixpkgs.nixlore.dev>
In-Reply-To: <197119@nixpkgs.nixlore.dev>
References: <197119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197119/commits/9fb00cb3319824d9a5d756e754556eaa58e2d0e0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/goreleaser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/goreleaser/default.nix b/pkgs/tools/misc/goreleaser/default.nix
index 65a1c82a6d89..9bc7b2d4898c 100644
--- a/pkgs/tools/misc/goreleaser/default.nix
+++ b/pkgs/tools/misc/goreleaser/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "goreleaser";
-  version = "1.12.2";
+  version = "1.12.3";
 
   src = fetchFromGitHub {
     owner = "goreleaser";
