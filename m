From: "stepech" <29132060+stepech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burpsuite: 2023.1.2 -> 2023.2.4 https://portswigger.net/burp/releases/professional-community-2023-2-4
Date: Sun, 26 Mar 2023 15:09:27 +0000
Message-ID: <223260.patch.877f8b10c203@nixpkgs.nixlore.dev>
In-Reply-To: <223260@nixpkgs.nixlore.dev>
References: <223260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223260/commits/877f8b10c20350ab88a3256ef519a2a708bc5e78
X-GitHub-Login: stepech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/burpsuite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/burpsuite/default.nix b/pkgs/tools/networking/burpsuite/default.nix
index 5d8ab54b1624..72591f74d87d 100644
--- a/pkgs/tools/networking/burpsuite/default.nix
+++ b/pkgs/tools/networking/burpsuite/default.nix
@@ -1,6 +1,6 @@
 { lib, fetchurl, jdk, buildFHSUserEnv, unzip, makeDesktopItem }:
 let
-  version = "2023.1.2";
+  version = "2023.2.4";
 
   src = fetchurl {
     name = "burpsuite.jar";
@@ -8,7 +8,7 @@ let
       "https://portswigger.net/burp/releases/download?productId=100&version=${version}&type=Jar"
       "https://web.archive.org/web/https://portswigger.net/burp/releases/download?productId=100&version=${version}&type=Jar"
     ];
-    sha256 = "620829b1a7bf9228e8671273d2f56f6dee4f16662712bcb4370923cb9d9a7540";
+    sha256 = "4e9cd298a03af8684306ca2dfe52e630f032c1df7ca8baecbd329c792137052f";
   };
 
   name = "burpsuite-${version}";
