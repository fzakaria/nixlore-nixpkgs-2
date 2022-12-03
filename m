From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtrack: 2021.4.35970 -> 2022.3.64281
Date: Sat, 03 Dec 2022 21:42:20 +0000
Message-ID: <204360.patch.81ebe7b74b05@nixpkgs.nixlore.dev>
In-Reply-To: <204360@nixpkgs.nixlore.dev>
References: <204360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204360/commits/81ebe7b74b0533316fc039e5a7e8402cbb273795
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2022-24347, CVE-2022-24442, CVE-2022-28648, CVE-2022-28649 and CVE-2022-28650.

Release notes can be accessed via the download page:
https://www.jetbrains.com/youtrack/download/previous.html
---
 pkgs/servers/jetbrains/youtrack.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jetbrains/youtrack.nix b/pkgs/servers/jetbrains/youtrack.nix
index 19a82bd8b939..d4e68bd2ee5a 100644
--- a/pkgs/servers/jetbrains/youtrack.nix
+++ b/pkgs/servers/jetbrains/youtrack.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "youtrack";
-  version = "2021.4.35970";
+  version = "2022.3.64281";
 
   jar = fetchurl {
     url = "https://download.jetbrains.com/charisma/${pname}-${version}.jar";
-    sha256 = "sha256-HB515TS0XXEAiT463nVHP/naeoF7nmeB+6EK0NJ+5c0=";
+    sha256 = "sha256-NW6j8rRl4ol8AU3c9Vhw021aH6eV4FQSWY203IkfAgc=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
