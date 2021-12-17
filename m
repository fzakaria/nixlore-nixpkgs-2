From: "nick black" <dankamongmen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notcurses: 2.4.9 -> 3.0.1
Date: Fri, 17 Dec 2021 04:21:13 +0000
Message-ID: <151048.patch.6962bc9f4659@nixpkgs.nixlore.dev>
In-Reply-To: <151048@nixpkgs.nixlore.dev>
References: <151048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151048/commits/6962bc9f46595b037c6248e11a422a4f828a110c
X-GitHub-Login: dankamongmen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/notcurses/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/notcurses/default.nix b/pkgs/development/libraries/notcurses/default.nix
index 07ef398e6f8a..06d9ea5aa2d8 100644
--- a/pkgs/development/libraries/notcurses/default.nix
+++ b/pkgs/development/libraries/notcurses/default.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "notcurses";
-  version = "2.4.9";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "dankamongmen";
     repo = "notcurses";
     rev = "v${version}";
-    sha256 = "sha256-J7yTNMvmcm69B+yF0PYLXFG8kkcnffWyUx3kEFU0ToI=";
+    sha256 = "sha256-0z0ya76ylsb8n2qnmkkmydys1l7cqj8f7azb74dz8p95krhi7mzq";
   };
 
   outputs = [ "out" "dev" ];
