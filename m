From: "imurillus" <4948877+discite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cryptomator: 1.6.14 -> 1.8.0
Date: Thu, 04 May 2023 19:17:25 +0000
Message-ID: <229950.patch.1decf33de047@nixpkgs.nixlore.dev>
In-Reply-To: <229950@nixpkgs.nixlore.dev>
References: <229950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229950/commits/1decf33de04719761bb8f5c1576efe2a9985ca8e
X-GitHub-Login: evil5519
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cryptomator/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
index 26d5698ee78f..8f94cf95b713 100644
--- a/pkgs/tools/security/cryptomator/default.nix
+++ b/pkgs/tools/security/cryptomator/default.nix
@@ -12,7 +12,7 @@ let
     owner = "cryptomator";
     repo = "cryptomator";
     rev = version;
-    sha256 = "sha256-4MjF2PDH0JB1biY4HO2wOC0i6EIGSlzkK6tDm8nzvIo=";
+    sha256 = "sha256-2nCaSL7OlS9f+PZPh0YiMvnjOaAqlQimkKWDSjSP+bQ=";
   };
 
   # perform fake build to make a fixed-output derivation out of the files downloaded from maven central (120MB)
