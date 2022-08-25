From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] guile-fibers: Add gettext to nativeBuildInputs
Date: Thu, 25 Aug 2022 03:59:58 +0000
Message-ID: <188250.patch.7bc3614b17bd@nixpkgs.nixlore.dev>
In-Reply-To: <188250@nixpkgs.nixlore.dev>
References: <188250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188250/commits/7bc3614b17bdd94bf7ba353f85ffc20ff95174fe
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/guile-modules/guile-fibers/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/guile-modules/guile-fibers/default.nix b/pkgs/development/guile-modules/guile-fibers/default.nix
index a36d84dc746b..a916c30a731d 100644
--- a/pkgs/development/guile-modules/guile-fibers/default.nix
+++ b/pkgs/development/guile-modules/guile-fibers/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , autoreconfHook
+, gettext
 , guile
 , pkg-config
 , texinfo
@@ -20,6 +21,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     autoreconfHook
+    gettext
     texinfo
     pkg-config
   ];
