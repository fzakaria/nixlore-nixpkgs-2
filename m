From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blackfire: 2.5.2 -> 2.6.0
Date: Sat, 12 Mar 2022 00:55:07 +0000
Message-ID: <163721.patch.e9bac4404f9c@nixpkgs.nixlore.dev>
In-Reply-To: <163721@nixpkgs.nixlore.dev>
References: <163721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163721/commits/e9bac4404f9c39c924c93304801bf56b68b52a01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/blackfire/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/blackfire/default.nix b/pkgs/development/tools/misc/blackfire/default.nix
index 6f82e0731088..c58a41f0568a 100644
--- a/pkgs/development/tools/misc/blackfire/default.nix
+++ b/pkgs/development/tools/misc/blackfire/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "blackfire";
-  version = "2.5.2";
+  version = "2.6.0";
 
   src = fetchurl {
     url = "https://packages.blackfire.io/debian/pool/any/main/b/blackfire/blackfire_${version}_amd64.deb";
-    sha256 = "1RO5yabSNpIz5lWXngMOZ1S2vtnLEkXIj1ZoIinRrQ0=";
+    sha256 = "GuB6AXMHBEMi+FQQzvk3xQa6KcYsXnOh3jWBm90Fsf8=";
   };
 
   nativeBuildInputs = [
