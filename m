From: =?utf-8?q?Carlos_Gonz=C3=A1lez_Vila?= <carlewis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php74: 7.4.26 -> 7.4.32
Date: Thu, 03 Nov 2022 12:28:03 +0000
Message-ID: <199335.patch.a6cd857529e4@nixpkgs.nixlore.dev>
In-Reply-To: <199335@nixpkgs.nixlore.dev>
References: <199335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199335/commits/a6cd857529e4a8a39ac96b56ad4ef89cff478c3a
X-GitHub-Login: carlewis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2021-21708  https://www.php.net/ChangeLog-7.php#PHP_7_4

Can't be cherry-picked from main (deprecated/unsupported)
---
 pkgs/development/interpreters/php/7.4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/7.4.nix b/pkgs/development/interpreters/php/7.4.nix
index 014ab75a080e..5b0ceba595b0 100644
--- a/pkgs/development/interpreters/php/7.4.nix
+++ b/pkgs/development/interpreters/php/7.4.nix
@@ -5,8 +5,8 @@ let
 
   base = callPackage generic (_args // {
 
-    version = "7.4.26";
-    sha256 = "0k803j5wf4jv72px0zqz2z2hxyk2w3jr6xyczy568dx4z2l8i2yn";
+    version = "7.4.32";
+    sha256 = "m0w8If+7TzXXuGXb+IU4u6F0IzUkiuHMKvwwPUVuOqY=";
   });
 
 in base.withExtensions ({ all, ... }: with all; ([
