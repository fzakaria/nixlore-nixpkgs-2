From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocserv: 1.1.2 -> 1.1.4
Date: Thu, 09 Dec 2021 00:09:14 +0000
Message-ID: <149750.patch.bf25e198eff0@nixpkgs.nixlore.dev>
In-Reply-To: <149750@nixpkgs.nixlore.dev>
References: <149750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149750/commits/bf25e198eff064c71009c61f2a95853ce9be2274
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ocserv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/ocserv/default.nix b/pkgs/tools/networking/ocserv/default.nix
index 5391ec03ae7c..68f1db4600a9 100644
--- a/pkgs/tools/networking/ocserv/default.nix
+++ b/pkgs/tools/networking/ocserv/default.nix
@@ -5,13 +5,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ocserv";
-  version = "1.1.2";
+  version = "1.1.4";
 
   src = fetchFromGitLab {
     owner = "openconnect";
     repo = "ocserv";
     rev = version;
-    sha256 = "gXolG4zTnJpgI32SuudhvlP9snI0k4Oa1mqE7eGbdE0=";
+    sha256 = "sha256-0/BDB7vuLRnp/xhsRTdd0z3FrFZcXwohKCDvQNkbVaI=";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config ];
