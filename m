From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libssh: 0.8.9 -> 0.9.6
Date: Sat, 04 Sep 2021 15:55:24 +0000
Message-ID: <136704.patch.857c6058cfc3@nixpkgs.nixlore.dev>
In-Reply-To: <136704@nixpkgs.nixlore.dev>
References: <136704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136704/commits/857c6058cfc31202419bad700026b118481aee75
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libssh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libssh/default.nix b/pkgs/development/libraries/libssh/default.nix
index c613cfab777b..80bfe76c60b8 100644
--- a/pkgs/development/libraries/libssh/default.nix
+++ b/pkgs/development/libraries/libssh/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libssh";
-  version = "0.8.9";
+  version = "0.9.6";
 
   src = fetchurl {
-    url = "https://www.libssh.org/files/0.8/${pname}-${version}.tar.xz";
-    sha256 = "09b8w9m5qiap8wbvz4613nglsynpk8hn0q9b929ny2y4l2fy2nc5";
+    url = "https://www.libssh.org/files/0.9/${pname}-${version}.tar.xz";
+    sha256 = "16w2mc7pyv9mijjlgacbz8dgczc7ig2m6m70w1pld04vpn2zig46";
   };
 
   postPatch = ''
