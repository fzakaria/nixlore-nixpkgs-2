From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monetdb: 11.43.9 -> 11.43.15
Date: Mon, 01 Aug 2022 00:10:59 +0000
Message-ID: <184374.patch.92521d9c1f30@nixpkgs.nixlore.dev>
In-Reply-To: <184374@nixpkgs.nixlore.dev>
References: <184374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184374/commits/92521d9c1f3005b27a7802427822be4ef7e1e1e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/monetdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/monetdb/default.nix b/pkgs/servers/sql/monetdb/default.nix
index 6cc0738454dd..fb8eae418b56 100644
--- a/pkgs/servers/sql/monetdb/default.nix
+++ b/pkgs/servers/sql/monetdb/default.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   pname = "monetdb";
-  version = "11.43.9";
+  version = "11.43.15";
 
   src = fetchurl {
     url = "https://dev.monetdb.org/downloads/sources/archive/MonetDB-${version}.tar.bz2";
-    sha256 = "sha256-DTpuL5caf4fmJMGq+1L3iyiSkLZYIUnejgJ/4LOk6kQ=";
+    sha256 = "sha256-KWGLyrxTmKm63dIZt5NUP3+tAC3Qpt584la+SfTt7o0=";
   };
 
   postPatch = ''
