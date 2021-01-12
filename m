From: =?utf-8?q?Milan_P=C3=A4ssler?= <milan@petabyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libzra: unstable-2020-08-10 -> unstable-2020-09-11
Date: Tue, 12 Jan 2021 12:25:34 +0000
Message-ID: <109111.patch.0bcff8dd26d7@nixpkgs.nixlore.dev>
In-Reply-To: <109111@nixpkgs.nixlore.dev>
References: <109111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109111/commits/0bcff8dd26d766886c53ad539eec45ff00a6b1de
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libzra/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libzra/default.nix b/pkgs/development/libraries/libzra/default.nix
index b5fe6e593566..6accf24ac28d 100644
--- a/pkgs/development/libraries/libzra/default.nix
+++ b/pkgs/development/libraries/libzra/default.nix
@@ -5,13 +5,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libzra";
-  version = "unstable-2020-08-10";
+  version = "unstable-2020-09-11";
 
   src = fetchFromGitHub {
     owner = "zraorg";
     repo = "zra";
-    rev = "e678980ae7e79efd716b4a6610fe9f148425fd6b";
-    sha256 = "132xyzhadahm01nas8gycjza5hs839fnpsh73im2a7wwfdw76z4h";
+    rev = "57abf2774dfc4624f14a0bc5bba71f044ce54a38";
+    sha256 = "10rlqj6ma02005gdcp57wp48d6cg0vkbv4vl9ai0zlgxyx1g6kc4";
     fetchSubmodules = true;
   };
 
