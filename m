From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/5]_poppler:_22.09.0_=E2=86=92_22.11.0?=
Date: Mon, 03 Oct 2022 14:43:58 +0000
Message-ID: <194232.patch.a06429504b67@nixpkgs.nixlore.dev>
In-Reply-To: <194232@nixpkgs.nixlore.dev>
References: <194232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194232/commits/a06429504b67debf3f50f55d1a6d6d3721031be1
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.freedesktop.org/archives/poppler/2022-October/015332.html
https://gitlab.freedesktop.org/poppler/poppler/-/compare/poppler-22.09.0...poppler-22.10.0

https://lists.freedesktop.org/archives/poppler/2022-November/015346.html
https://gitlab.freedesktop.org/poppler/poppler/-/compare/poppler-22.10.0...poppler-22.11.0
---
 pkgs/development/libraries/poppler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index a4311e7fcd05..ccae3037e092 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -47,13 +47,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "poppler-${suffix}";
-  version = "22.09.0"; # beware: updates often break cups-filters build, check texlive and scribus too!
+  version = "22.11.0"; # beware: updates often break cups-filters build, check texlive and scribus too!
 
   outputs = [ "out" "dev" ];
 
   src = fetchurl {
     url = "https://poppler.freedesktop.org/poppler-${version}.tar.xz";
-    hash = "sha256-16j3SCETWcrbd0uj4Y7NpkZLNAJwRcBkjrMNWFKkHi4=";
+    hash = "sha256-CTuphE7XdChVFzYcFeIaMbpN8nikmSY9RAPMp08tqCg=";
   };
 
   nativeBuildInputs = [
