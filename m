From: "stepech" <29132060+stepech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burpsuite: 2023.5.2 -> 2023.5.3
Date: Thu, 08 Jun 2023 14:16:12 +0000
Message-ID: <236666.patch.da9eb999cbc6@nixpkgs.nixlore.dev>
In-Reply-To: <236666@nixpkgs.nixlore.dev>
References: <236666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236666/commits/da9eb999cbc6dfb9f3bc7623c1032fabb7ee4a17
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://portswigger.net/burp/releases/professional-community-2023-5-3
(cherry picked from commit 37bb799697d73967451dd7cf960931a28c85d6b0)
---
 pkgs/tools/networking/burpsuite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/burpsuite/default.nix b/pkgs/tools/networking/burpsuite/default.nix
index 922133daa814..840890a12ed9 100644
--- a/pkgs/tools/networking/burpsuite/default.nix
+++ b/pkgs/tools/networking/burpsuite/default.nix
@@ -1,6 +1,6 @@
 { lib, fetchurl, jdk, buildFHSEnv, unzip, makeDesktopItem }:
 let
-  version = "2023.5.2";
+  version = "2023.5.3";
 
   src = fetchurl {
     name = "burpsuite.jar";
@@ -8,7 +8,7 @@ let
       "https://portswigger.net/burp/releases/download?productId=100&version=${version}&type=Jar"
       "https://web.archive.org/web/https://portswigger.net/burp/releases/download?productId=100&version=${version}&type=Jar"
     ];
-    sha256 = "0afcea8603a57e531792764a37e16e7c90634cca06eb51e6e8b031f0283d84ce";
+    sha256 = "e2e9a9b307b5b54daf724ae7f5fda22b9cbd8382a4c72e18b85ac39b3e8a16ab";
   };
 
   name = "burpsuite-${version}";
