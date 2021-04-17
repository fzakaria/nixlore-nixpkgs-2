From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/editors/featherpad/default.nix
Date: Sat, 17 Apr 2021 01:11:27 +0000
Message-ID: <119675.patch.e3843d421ff3@nixpkgs.nixlore.dev>
In-Reply-To: <119675@nixpkgs.nixlore.dev>
References: <119675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119675/commits/e3843d421ff3e1e275bf8e6102c6c5dbce50bed7
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/featherpad/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/featherpad/default.nix b/pkgs/applications/editors/featherpad/default.nix
index c9366e31fa61..42c8e77ac68e 100644
--- a/pkgs/applications/editors/featherpad/default.nix
+++ b/pkgs/applications/editors/featherpad/default.nix
@@ -1,5 +1,6 @@
 { lib, mkDerivation, cmake, hunspell, pkg-config, qttools, qtbase, qtsvg, qtx11extras
 , fetchFromGitHub }:
+
 mkDerivation rec {
   pname = "featherpad";
   version = "0.18.0";
