From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h2: 2.1.210 -> 2.2.220
Date: Sat, 08 Jul 2023 10:00:20 +0000
Message-ID: <242239.patch.ed04798c4b41@nixpkgs.nixlore.dev>
In-Reply-To: <242239@nixpkgs.nixlore.dev>
References: <242239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242239/commits/ed04798c4b41cf1e5d7899cc2129869a38903148
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
https://github.com/h2database/h2database/releases/tag/version-2.2.220
https://github.com/h2database/h2database/releases/tag/version-2.1.214
https://github.com/h2database/h2database/releases/tag/version-2.1.212
---
 pkgs/servers/h2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/h2/default.nix b/pkgs/servers/h2/default.nix
index 62e1e22992f6..3ec3c396a7e8 100644
--- a/pkgs/servers/h2/default.nix
+++ b/pkgs/servers/h2/default.nix
@@ -1,11 +1,11 @@
 { lib, stdenv, fetchzip, jre, makeWrapper }:
 stdenv.mkDerivation rec {
   pname = "h2";
-  version = "2.1.210";
+  version = "2.2.220";
 
   src = fetchzip {
-    url = "https://github.com/h2database/h2database/releases/download/version-${version}/h2-2022-01-17.zip";
-    sha256 = "0zcjblhjj98dsj954ia3by9vx5w7mix1dzi85jnvp18kxmbldmf4";
+    url = "https://github.com/h2database/h2database/releases/download/version-${version}/h2-2023-07-04.zip";
+    hash = "sha256-nSOkCZuHcy0GR4SRjx524+MLqxJyO1PRkImPOFR1yts=";
   };
 
   outputs = [ "out" "doc" ];
