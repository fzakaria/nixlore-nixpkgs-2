From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfilezilla: 0.36.0 -> 0.37.0
Date: Tue, 05 Apr 2022 00:03:15 +0000
Message-ID: <167253.patch.d2600fb2466e@nixpkgs.nixlore.dev>
In-Reply-To: <167253@nixpkgs.nixlore.dev>
References: <167253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167253/commits/d2600fb2466e4e08d0d7d72d1daf93535738029d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libfilezilla/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libfilezilla/default.nix b/pkgs/development/libraries/libfilezilla/default.nix
index b02b856442bf..22507faa6fec 100644
--- a/pkgs/development/libraries/libfilezilla/default.nix
+++ b/pkgs/development/libraries/libfilezilla/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libfilezilla";
-  version = "0.36.0";
+  version = "0.37.0";
 
   src = fetchurl {
     url = "https://download.filezilla-project.org/${pname}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-wCccGO3n+7yCayHJcsLLD/lnRO5aFckdjXTpvDhTqHI=";
+    sha256 = "sha256-L4WjeCCyHjOMtLMRVHCSJxq0vTPxYgf3B+CFtZkbTNU=";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config ];
