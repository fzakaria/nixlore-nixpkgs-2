From: "Tomasz Hanc" <7013293+tomaszhanc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php81: 8.1.9 -> 8.1.10
Date: Sun, 11 Sep 2022 20:37:02 +0000
Message-ID: <190842.patch.ae45659ac939@nixpkgs.nixlore.dev>
In-Reply-To: <190842@nixpkgs.nixlore.dev>
References: <190842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190842/commits/ae45659ac939bf96b575db51288eb2636e67a465
X-GitHub-Login: tomaszhanc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update PHP 8.1.9 to 8.1.0
---
 pkgs/development/interpreters/php/8.1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/8.1.nix b/pkgs/development/interpreters/php/8.1.nix
index 37e471601ddb..8f3f41248309 100644
--- a/pkgs/development/interpreters/php/8.1.nix
+++ b/pkgs/development/interpreters/php/8.1.nix
@@ -2,8 +2,8 @@
 
 let
   base = callPackage ./generic.nix (_args // {
-    version = "8.1.9";
-    hash = "sha256-nrsOLlcdtv1ZMEKNyy0Z7T4FAzjsHxNHwoLK6S/Ahv8=";
+    version = "8.1.10";
+    hash = "sha256-LejgQCKF98Voh97+ZRkiMIre1YumC+/PO3dyAgnjHxA=";
   });
 
 in
