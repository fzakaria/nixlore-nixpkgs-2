From: "Sable Seyler" <sable@seyleri.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] terra: update to support new override
Date: Sun, 06 Jun 2021 02:38:01 +0000
Message-ID: <125896.patch.da575846cb1b@nixpkgs.nixlore.dev>
In-Reply-To: <125896@nixpkgs.nixlore.dev>
References: <125896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125896/commits/da575846cb1bf27e692c95888c8895362b0c01ef
X-GitHub-Login: sableseyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/terra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
index 8006f47ab5f1..463d2893df71 100644
--- a/pkgs/development/compilers/terra/default.nix
+++ b/pkgs/development/compilers/terra/default.nix
@@ -32,8 +32,8 @@ in stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "terralang";
     repo = "terra";
-    rev = "release-${version}";
-    sha256 = "15ik32xnwyf3g57jvvaz24f6a18lv3a86341rzjbs30kd5045qzd";
+    rev = "99ff93f8c60c89bbe2dc7c63eab9bfe2f4c4833e";
+    sha256 = "0ww54xjvv6p8jwsh6hml3v527zgnv2gj58gpb818bbg4k1jwa5fl";
   };
 
   nativeBuildInputs = [ cmake ];
