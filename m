From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p3x-onenote: set supported platforms
Date: Sat, 25 Feb 2023 10:21:31 +0000
Message-ID: <218203.patch.6dcf81061ae0@nixpkgs.nixlore.dev>
In-Reply-To: <218203@nixpkgs.nixlore.dev>
References: <218203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218203/commits/6dcf81061ae003e14ffb410382704f420ee178a6
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixing build issue on not supported platforms
---
 pkgs/applications/office/p3x-onenote/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/p3x-onenote/default.nix b/pkgs/applications/office/p3x-onenote/default.nix
index 43b511c74a6b..b2554cea7a69 100644
--- a/pkgs/applications/office/p3x-onenote/default.nix
+++ b/pkgs/applications/office/p3x-onenote/default.nix
@@ -46,6 +46,6 @@ appimageTools.wrapType2 rec {
     description = "Linux Electron Onenote - A Linux compatible version of OneNote";
     license = licenses.mit;
     maintainers = with maintainers; [ tiagolobocastro ];
-    platforms = platforms.linux;
+    platforms = [ "x86_64-linux" "aarch64-linux" "armv7l-linux" ];
   };
 }
