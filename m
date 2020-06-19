From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] liburing: 0.6pre600 -> 0.7pre700
Date: Fri, 19 Jun 2020 06:40:33 +0000
Message-ID: <91079.patch.79bb73ad0fc4@nixpkgs.nixlore.dev>
In-Reply-To: <91079@nixpkgs.nixlore.dev>
References: <91079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91079/commits/79bb73ad0fc46fe9d285b0e670ffba89d26c5501
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/liburing/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/liburing/default.nix b/pkgs/development/libraries/liburing/default.nix
index 519023bb27e1..188d37d17343 100644
--- a/pkgs/development/libraries/liburing/default.nix
+++ b/pkgs/development/libraries/liburing/default.nix
@@ -4,12 +4,12 @@
 
 stdenv.mkDerivation rec {
   pname = "liburing";
-  version = "0.6pre600_${builtins.substring 0 8 src.rev}";
+  version = "0.7pre700_${builtins.substring 0 8 src.rev}";
 
   src = fetchgit {
     url    = "http://git.kernel.dk/${pname}";
-    rev    = "f2e1f3590f7bed3040bd1691676b50839f7d5c39";
-    sha256 = "0wg0pgcbilbb2wg08hsvd18q1m8vdk46b3piz7qb1pvgyq01idj2";
+    rev    = "94ba6378bea8db499bedeabb54ab20fcf41555cf";
+    sha256 = "1idg4jwqqhjrdn1gc843z6hdhi34v1q67n6x205h75pkax24pyig";
   };
 
   separateDebugInfo = true;
