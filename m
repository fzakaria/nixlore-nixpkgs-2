From: "Will R" <github@astutecat.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zld: 1.3.3 -> 1.3.4
Date: Mon, 29 Aug 2022 17:24:06 +0000
Message-ID: <188830.patch.9382ce191fb5@nixpkgs.nixlore.dev>
In-Reply-To: <188830@nixpkgs.nixlore.dev>
References: <188830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188830/commits/9382ce191fb5cf27e0d7449118380309802ab897
X-GitHub-Login: astutecat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/zld/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/zld/default.nix b/pkgs/development/tools/zld/default.nix
index 408e3308b658..69385c688ea7 100644
--- a/pkgs/development/tools/zld/default.nix
+++ b/pkgs/development/tools/zld/default.nix
@@ -2,10 +2,10 @@
 
 stdenv.mkDerivation rec {
   pname = "zld";
-  version = "1.3.3";
+  version = "1.3.4";
   src = fetchzip {
     url = "https://github.com/michaeleisel/zld/releases/download/${version}/zld.zip";
-    sha256 = "0qb4l7a4vhpnzkgzhw0jivz40jr5gdhqfyynhbkhn7ryh5s52d1p";
+    sha256 = "1rzdcrky0dl9n7niv39a5gc7q7rwl8jv6h77nvm6gwdymkjf2973";
   };
 
   installPhase = ''
