From: "jitwit" <jrn@bluefarm.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] j: j901e -> j901f
Date: Thu, 27 Aug 2020 19:55:57 +0000
Message-ID: <96494.patch.422ef5ed78ea@nixpkgs.nixlore.dev>
In-Reply-To: <96494@nixpkgs.nixlore.dev>
References: <96494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96494/commits/422ef5ed78ea5ac6ec72ccd31fe2d7e1b3866035
X-GitHub-Login: jitwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/j/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/j/default.nix b/pkgs/development/interpreters/j/default.nix
index 8e6b434281eb..0ac66d0ca97a 100644
--- a/pkgs/development/interpreters/j/default.nix
+++ b/pkgs/development/interpreters/j/default.nix
@@ -5,12 +5,12 @@
 stdenv.mkDerivation rec {
   pname = "j";
   version = "901";
-  jtype = "release-e";
+  jtype = "release-f";
   src = fetchFromGitHub {
     owner = "jsoftware";
     repo = "jsource";
     rev = "j${version}-${jtype}";
-    sha256 = "13ky37rrl6mc66fckrdnrw64gmvq1qlv6skzd513lab4d0wigshw";
+    sha256 = "1776021m0j1aanzwg60by83n53pw7i6afd5wplfzczwk8bywax4p";
     name = "jsource";
   };
 
