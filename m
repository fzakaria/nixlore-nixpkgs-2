From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inetutils: replace name with pname&version
Date: Sun, 01 Aug 2021 20:30:30 +0000
Message-ID: <132349.patch.6d89e209ab61@nixpkgs.nixlore.dev>
In-Reply-To: <132349@nixpkgs.nixlore.dev>
References: <132349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132349/commits/6d89e209ab61e6f08a6a4dd1670b71ed7fb7ebb8
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/inetutils/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/inetutils/default.nix b/pkgs/tools/networking/inetutils/default.nix
index 285031aaca52..6c28b30b8dc5 100644
--- a/pkgs/tools/networking/inetutils/default.nix
+++ b/pkgs/tools/networking/inetutils/default.nix
@@ -3,10 +3,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "inetutils-1.9.4";
+  pname = "inetutils";
+  version = "1.9.4";
 
   src = fetchurl {
-    url = "mirror://gnu/inetutils/${name}.tar.gz";
+    url = "mirror://gnu/inetutils/inetutils-${version}.tar.gz";
     sha256 = "05n65k4ixl85dc6rxc51b1b732gnmm8xnqi424dy9f1nz7ppb3xy";
   };
 
