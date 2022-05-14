From: "yqrashawn" <namy.19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goku 0.5.1 -> 0.5.2 (#1)
Date: Sat, 14 May 2022 01:46:20 +0000
Message-ID: <172958.patch.65c8b9109066@nixpkgs.nixlore.dev>
In-Reply-To: <172958@nixpkgs.nixlore.dev>
References: <172958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172958/commits/65c8b910906691ddb54946e904ac6081b8b453f5
X-GitHub-Login: yqrashawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/goku/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/goku/default.nix b/pkgs/os-specific/darwin/goku/default.nix
index 32a7f20befda..af70aaccc464 100644
--- a/pkgs/os-specific/darwin/goku/default.nix
+++ b/pkgs/os-specific/darwin/goku/default.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "goku";
-  version = "0.5.1";
+  version = "0.5.2";
 
   src = fetchurl {
     url = "https://github.com/yqrashawn/GokuRakuJoudo/releases/download/v${version}/goku.zip";
-    sha256 = "7c9304a5b4265575ca154bc0ebc04fcf812d14981775966092946cf82f65c782";
+    sha256 = "506eccdabedc68c112778b13ded65099327267c2e3fd488916e3a340bc312954";
   };
 
   nativeBuildInputs = [
