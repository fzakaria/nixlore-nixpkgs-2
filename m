From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsibreak: 0.12.8 -> 0.12.13
Date: Fri, 25 Sep 2020 20:31:12 +0000
Message-ID: <98791.patch.1a9ecdf2401f@nixpkgs.nixlore.dev>
In-Reply-To: <98791@nixpkgs.nixlore.dev>
References: <98791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98791/commits/1a9ecdf2401faba9af7589ce3fcb69636d49c1ba
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88c8a3c69f97b1dda4f1b8f4c47f07b11bd9f6d1)
---
 pkgs/applications/misc/rsibreak/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/rsibreak/default.nix b/pkgs/applications/misc/rsibreak/default.nix
index eefc0a0c5772..432cbfb9b693 100644
--- a/pkgs/applications/misc/rsibreak/default.nix
+++ b/pkgs/applications/misc/rsibreak/default.nix
@@ -7,13 +7,13 @@
 let
   pname = "rsibreak";
   version = "0.12";
-  revision = ".8";
+  revision = ".13";
 in mkDerivation rec {
   name = "rsibreak-${version}${revision}";
 
   src = fetchurl {
     url = "https://download.kde.org/stable/${pname}/${version}/${name}.tar.xz";
-    sha256 = "1qn9xdjx9zzw47jsj7f4nkqmrangfhdgafm2jxm7cm6z6kcvzr28";
+    sha256 = "N0C+f788fq5yotSC54H2K4WDc6PnGi8Nh/vXL4v0fxo=";
   };
 
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
