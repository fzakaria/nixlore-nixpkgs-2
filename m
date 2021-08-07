From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] freshrss: 1.18.1 -> 1.19.2
Date: Sat, 07 Aug 2021 17:45:17 +0000
Message-ID: <133035.patch.304b1479985d@nixpkgs.nixlore.dev>
In-Reply-To: <133035@nixpkgs.nixlore.dev>
References: <133035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133035/commits/304b1479985d2bcd77964628c6c256e9ae86464a
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/FreshRSS/FreshRSS/releases/tag/1.19.0
https://github.com/FreshRSS/FreshRSS/releases/tag/1.19.1
https://github.com/FreshRSS/FreshRSS/releases/tag/1.19.2
---
 pkgs/servers/freshrss/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/freshrss/default.nix b/pkgs/servers/freshrss/default.nix
index 8f1639d7dc69..234a5b3ebd36 100644
--- a/pkgs/servers/freshrss/default.nix
+++ b/pkgs/servers/freshrss/default.nix
@@ -2,7 +2,7 @@
 
 let
   pname = "FreshRSS";
-  version = "1.18.1";
+  version = "1.19.2";
 in
 stdenv.mkDerivation {
   inherit pname version;
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
     owner = pname;
     repo = pname;
     rev = version;
-    sha256 = "189rwfpp5chv11p12bkyr64wpxap03gkhim90vm961qnixbypbdw";
+    sha256 = "sha256-UUDMYgYPvIuL5Jw2fFhJGoJ4KLNUBpk2pPc2UNa+ZSE=";
   };
 
   passthru.tests = nixosTests.freshrss;
