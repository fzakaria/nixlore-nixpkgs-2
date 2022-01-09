From: "Marcel Novotny" <marceln@xcroco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitsi-videobridge: 2.1-570-gb802be83 -> jitsi-videobridge_2.1-595-g3637fda4
Date: Sun, 09 Jan 2022 23:07:00 +0000
Message-ID: <154199.patch.e83db6df6f52@nixpkgs.nixlore.dev>
In-Reply-To: <154199@nixpkgs.nixlore.dev>
References: <154199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154199/commits/e83db6df6f5268faa0d1965fe55264305221a17f
X-GitHub-Login: novmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jitsi-videobridge/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jitsi-videobridge/default.nix b/pkgs/servers/jitsi-videobridge/default.nix
index 7c2d8b80de0c..a7a6667d6bfa 100644
--- a/pkgs/servers/jitsi-videobridge/default.nix
+++ b/pkgs/servers/jitsi-videobridge/default.nix
@@ -2,10 +2,10 @@
 
 let
   pname = "jitsi-videobridge2";
-  version = "2.1-570-gb802be83";
+  version = "2.1-595-g3637fda4";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
-    sha256 = "0SLaCIjMN2/+Iushyz8OQpRHHBYVqn6+DpwNGbQEzy4=";
+    sha256 = "vwn9C8M3wwiIqwxAu1MDe2ra2SCQ2Hssco5J/xUFoKM=";
   };
 in
 stdenv.mkDerivation {
