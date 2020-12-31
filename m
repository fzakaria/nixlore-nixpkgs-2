From: "Luke Bentley-Fox" <git@lukebentleyfox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg: 2.2.25 -> 2.2.26
Date: Thu, 31 Dec 2020 12:25:40 +0000
Message-ID: <108037.patch.4a8ada15a880@nixpkgs.nixlore.dev>
In-Reply-To: <108037@nixpkgs.nixlore.dev>
References: <108037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108037/commits/4a8ada15a880d1b3f65fb2c3b097cec4260a7be4
X-GitHub-Login: lukebfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/22.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
index d6c96798b5e6..c2861574c2b8 100644
--- a/pkgs/tools/security/gnupg/22.nix
+++ b/pkgs/tools/security/gnupg/22.nix
@@ -16,11 +16,11 @@ assert guiSupport -> pinentry != null && enableMinimal == false;
 stdenv.mkDerivation rec {
   pname = "gnupg";
 
-  version = "2.2.25";
+  version = "2.2.26";
 
   src = fetchurl {
     url = "mirror://gnupg/gnupg/${pname}-${version}.tar.bz2";
-    sha256 = "02n3klqbyzxyil13sg4wa0pcwr7vs7zjaslis926yjxg8yr0fly5";
+    sha256 = "0vgzrwafi4s4q5ixn4inwm0ir6acz405kghnvxsj3lpsr7k6jxai";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
