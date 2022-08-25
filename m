From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] guile-fibers: move texinfo to nativeBuildInputs
Date: Thu, 25 Aug 2022 03:59:57 +0000
Message-ID: <188250.patch.5f7f0e441155@nixpkgs.nixlore.dev>
In-Reply-To: <188250@nixpkgs.nixlore.dev>
References: <188250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188250/commits/5f7f0e4411555c18ba9bafe9d0cc0b36aa9e1b0f
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/guile-modules/guile-fibers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/guile-modules/guile-fibers/default.nix b/pkgs/development/guile-modules/guile-fibers/default.nix
index 7b46f51a9858..a36d84dc746b 100644
--- a/pkgs/development/guile-modules/guile-fibers/default.nix
+++ b/pkgs/development/guile-modules/guile-fibers/default.nix
@@ -20,11 +20,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     autoreconfHook
+    texinfo
     pkg-config
   ];
   buildInputs = [
     guile
-    texinfo
   ];
 
   autoreconfPhase = "./autogen.sh";
