From: "Jen-Chieh Shen" <jcs090218@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] try scope name
Date: Fri, 17 Jun 2022 18:20:28 +0000
Message-ID: <178053.patch.fd6c3421647a@nixpkgs.nixlore.dev>
In-Reply-To: <178053@nixpkgs.nixlore.dev>
References: <178053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178053/commits/fd6c3421647a7356f4ba5fdd944f7c733a1907d9
X-GitHub-Login: jcs090218
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/eask/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/eask/default.nix b/pkgs/development/tools/eask/default.nix
index 0632982390ff..8890a4e9e3d1 100644
--- a/pkgs/development/tools/eask/default.nix
+++ b/pkgs/development/tools/eask/default.nix
@@ -6,7 +6,7 @@ let
     inherit (stdenv.hostPlatform) system;
   };
 in
-nodePackages.eask.override {
+nodePackages.@emacs-eask/eask.override {
   name = "eask";
   meta = with lib; {
     description = "Command-line tool for building and testing Emacs Lisp packages";
