From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsarchiver: 0.8.6 -> 0.8.7
Date: Fri, 24 Mar 2023 03:16:58 +0000
Message-ID: <222836.patch.df9b4a57c11c@nixpkgs.nixlore.dev>
In-Reply-To: <222836@nixpkgs.nixlore.dev>
References: <222836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222836/commits/df9b4a57c11c115b50c752b1e64186fdeaec7453
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/fsarchiver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/archivers/fsarchiver/default.nix b/pkgs/tools/archivers/fsarchiver/default.nix
index cfa3c3c51161..e9265108bb95 100644
--- a/pkgs/tools/archivers/fsarchiver/default.nix
+++ b/pkgs/tools/archivers/fsarchiver/default.nix
@@ -3,7 +3,7 @@
 , libgcrypt, e2fsprogs, util-linux, libgpg-error }:
 
 let
-  version = "0.8.6";
+  version = "0.8.7";
 
 in stdenv.mkDerivation {
   pname = "fsarchiver";
@@ -13,7 +13,7 @@ in stdenv.mkDerivation {
     owner = "fdupoux";
     repo = "fsarchiver";
     rev = version;
-    sha256 = "sha256-7AfCI4abcUijobEl6FO+5A/FRwxPkNko44u85WbTwuc=";
+    sha256 = "sha256-1ZIqFgB05gV1L7P/AIL4qfYT4cNMp75QElEM64BXyO8=";
   };
 
   nativeBuildInputs = [
