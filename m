From: "Raimon Grau" <raimonster@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metabase: 0.37.5 -> 0.37.7
Date: Tue, 19 Jan 2021 11:56:25 +0000
Message-ID: <109952.patch.901c3f2a821c@nixpkgs.nixlore.dev>
In-Reply-To: <109952@nixpkgs.nixlore.dev>
References: <109952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109952/commits/901c3f2a821c51b404647aed8499c2acdce9d84a
X-GitHub-Login: kidd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/metabase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
index 0e1b207a755a..92db2dea6bc3 100644
--- a/pkgs/servers/metabase/default.nix
+++ b/pkgs/servers/metabase/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "metabase";
-  version = "0.37.5";
+  version = "0.37.7";
 
   src = fetchurl {
     url = "https://downloads.metabase.com/v${version}/metabase.jar";
-    sha256 = "1wvq5nx3y28w8wn6wyy650gc32hgkx7inbcylrdirhagzqhcm8z6";
+    sha256 = "1j9i7ffrjrqqa6fzkxy2csjcyxwlgi32ha290jl2lqz4qvfc51h2";
   };
 
   nativeBuildInputs = [ makeWrapper ];
