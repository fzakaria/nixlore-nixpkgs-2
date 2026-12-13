From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emoji-runner: 3.0.8 -> 3.1.0
Date: Sun, 13 Dec 2026 06:41:44 +0000
Message-ID: <601714.patch.3cb195119dbf@nixpkgs.nixlore.dev>
In-Reply-To: <601714@nixpkgs.nixlore.dev>
References: <601714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601714/commits/3cb195119dbfdc42994a4cf2a50573dc5f115af0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emoji-runner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/emoji-runner/package.nix b/pkgs/by-name/em/emoji-runner/package.nix
index a278bdb20155..a9fb90277a9f 100644
--- a/pkgs/by-name/em/emoji-runner/package.nix
+++ b/pkgs/by-name/em/emoji-runner/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "emoji-runner";
-  version = "3.0.8";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "alex1701c";
     repo = "EmojiRunner";
     tag = finalAttrs.version;
-    hash = "sha256-3uMk4PaKE3rTnhJueu7L6u4BX7ev+SSDak8o0l6enQU=";
+    hash = "sha256-MO2N0XKo+o7gRp9Opw155MAAUhnpTgdMbVTEHIeXuL8=";
   };
 
   dontWrapQtApps = true;
