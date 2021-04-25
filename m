From: "Philipp Kern" <pkern@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jicofo: 1.0-690 -> 1.0-740
Date: Sun, 25 Apr 2021 10:11:31 +0000
Message-ID: <120583.patch.33d421b6625d@nixpkgs.nixlore.dev>
In-Reply-To: <120583@nixpkgs.nixlore.dev>
References: <120583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120583/commits/33d421b6625dcd65f56e19dc515ece0243f11924
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jicofo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jicofo/default.nix b/pkgs/servers/jicofo/default.nix
index 49e40713a0a4..bcbd5389af30 100644
--- a/pkgs/servers/jicofo/default.nix
+++ b/pkgs/servers/jicofo/default.nix
@@ -2,10 +2,10 @@
 
 let
   pname = "jicofo";
-  version = "1.0-690";
+  version = "1.0-740";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
-    sha256 = "1w5nz2p6scd7w0ac93vhxlk5i8in5160c0icwl27m4x4km9xf6al";
+    sha256 = "1p590n0l7xn27zkbmlp5pzdxp51dmwc0my2zwaj9cpnxqq7cdj23";
   };
 in
 stdenv.mkDerivation {
