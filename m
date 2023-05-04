From: "imurillus" <4948877+discite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Correcting the SHA-256-Nix
Date: Thu, 04 May 2023 19:17:26 +0000
Message-ID: <229950.patch.8c1e14f01dcf@nixpkgs.nixlore.dev>
In-Reply-To: <229950@nixpkgs.nixlore.dev>
References: <229950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229950/commits/8c1e14f01dcfb4d8f1fe9148b109fe8e5bf2fe07
X-GitHub-Login: evil5519
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cryptomator/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
index 8f94cf95b713..26d5698ee78f 100644
--- a/pkgs/tools/security/cryptomator/default.nix
+++ b/pkgs/tools/security/cryptomator/default.nix
@@ -12,7 +12,7 @@ let
     owner = "cryptomator";
     repo = "cryptomator";
     rev = version;
-    sha256 = "sha256-2nCaSL7OlS9f+PZPh0YiMvnjOaAqlQimkKWDSjSP+bQ=";
+    sha256 = "sha256-4MjF2PDH0JB1biY4HO2wOC0i6EIGSlzkK6tDm8nzvIo=";
   };
 
   # perform fake build to make a fixed-output derivation out of the files downloaded from maven central (120MB)
