From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wine: 5.0 -> 5.0.1
Date: Wed, 29 Jul 2020 05:04:14 +0000
Message-ID: <94137.patch.1640b55c472b@nixpkgs.nixlore.dev>
In-Reply-To: <94137@nixpkgs.nixlore.dev>
References: <94137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94137/commits/1640b55c472b66d24b1b78f23664889c0eedf159
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/wine/sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
index d30d4bcdc1c2..ab5c57878a00 100644
--- a/pkgs/misc/emulators/wine/sources.nix
+++ b/pkgs/misc/emulators/wine/sources.nix
@@ -13,9 +13,9 @@ let fetchurl = args@{url, sha256, ...}:
 in rec {
 
   stable = fetchurl rec {
-    version = "5.0";
+    version = "5.0.1";
     url = "https://dl.winehq.org/wine/source/5.0/wine-${version}.tar.xz";
-    sha256 = "1d0kcy338radq07hrnzcpc9lc9j2fvzjh37q673002x8d6x5058q";
+    sha256 = "152q6iw778asywgz21w3gndrqrk24mab1h4i74d6w3dwqh2k9c8j";
 
     ## see http://wiki.winehq.org/Gecko
     gecko32 = fetchurl rec {
