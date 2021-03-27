From: "Bernard Fortz" <bernard.fortz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwig-studio: 3.3.3 -> 3.3.6
Date: Sat, 27 Mar 2021 14:52:53 +0000
Message-ID: <117795.patch.d1599260b358@nixpkgs.nixlore.dev>
In-Reply-To: <117795@nixpkgs.nixlore.dev>
References: <117795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117795/commits/d1599260b358d75b2c999bb368208c561bbe5c2d
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
index 87638ebbe6c4..4e9762b3e703 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bitwig-studio";
-  version = "3.3.3";
+  version = "3.3.6";
 
   src = fetchurl {
     url = "https://downloads.bitwig.com/stable/${version}/${pname}-${version}.deb";
-    sha256 = "sha256-NDkGHJDr6TCHEhgSKK7jLYk5RjGEj8+lDYZ4ywvG20g=";
+    sha256 = "10nf29zr0xg9mxmknkc39jh3y9kpxzy5wg1v0s3kkd180lja9zpn";
   };
 
   nativeBuildInputs = [ dpkg makeWrapper wrapGAppsHook ];
