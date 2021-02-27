From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim: 1.4.2 -> 1.4.4
Date: Sat, 27 Feb 2021 05:43:03 +0000
Message-ID: <114534.patch.c80d8c6f3833@nixpkgs.nixlore.dev>
In-Reply-To: <114534@nixpkgs.nixlore.dev>
References: <114534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114534/commits/c80d8c6f3833f4af413574db8ef5d969b11b18e6
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/nim/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
index 27427e75d003..75b1a0f00203 100644
--- a/pkgs/development/compilers/nim/default.nix
+++ b/pkgs/development/compilers/nim/default.nix
@@ -4,10 +4,10 @@
 , pcre, readline, boehmgc, sqlite, nim-unwrapped, nimble-unwrapped }:
 
 let
-  version = "1.4.2";
+  version = "1.4.4";
   src = fetchurl {
     url = "https://nim-lang.org/download/nim-${version}.tar.xz";
-    sha256 = "0q8i56343b69f1bh48a8vxkqman9i2kscyj0lf017n3xfy1pb903";
+    sha256 = "03k642nnjca0s6jlbn1v4jld51mbkix97jli4ky74gqlxyfp4wvd";
   };
 
   meta = with lib; {
@@ -156,13 +156,13 @@ let
 
     nimble-unwrapped = stdenv.mkDerivation rec {
       pname = "nimble-unwrapped";
-      version = "0.12.0";
+      version = "0.13.1";
 
       src = fetchFromGitHub {
         owner = "nim-lang";
         repo = "nimble";
         rev = "v" + version;
-        sha256 = "0vx0mdk31n00dr2rhiip6f4x7aa3z3mnblnmwk7f65ixd5hayq6y";
+        sha256 = "1idb4r0kjbqv16r6bgmxlr13w2vgq5332hmnc8pjbxiyfwm075x8";
       };
 
       nativeBuildInputs = [ nim-unwrapped ];
