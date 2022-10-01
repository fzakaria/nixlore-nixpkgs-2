From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] txr: 280 -> 282
Date: Sat, 01 Oct 2022 04:19:53 +0000
Message-ID: <193844.patch.6ee8d3f5fe8e@nixpkgs.nixlore.dev>
In-Reply-To: <193844@nixpkgs.nixlore.dev>
References: <193844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193844/commits/6ee8d3f5fe8e5c026b1e0637c914895c7bb6c3f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/txr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/txr/default.nix b/pkgs/tools/misc/txr/default.nix
index 41b30f5f4a21..9666c7697222 100644
--- a/pkgs/tools/misc/txr/default.nix
+++ b/pkgs/tools/misc/txr/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "txr";
-  version = "280";
+  version = "282";
 
   src = fetchurl {
     url = "http://www.kylheku.com/cgit/txr/snapshot/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-1iqWerUehLFPM63ZjJYY6xo9oHoNK7ne/a6M3+4L4so=";
+    sha256 = "sha256-XxBGdhDYITvpr4ofydr71JAre0c6gtiylFz6XqbS/uU=";
   };
 
   buildInputs = [ libffi ];
