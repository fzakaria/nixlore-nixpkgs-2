From: "David Baynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] goimapnotify: Add darwin to platforms
Date: Sat, 01 Oct 2022 00:49:02 +0000
Message-ID: <193797.patch.6126aee18695@nixpkgs.nixlore.dev>
In-Reply-To: <193797@nixpkgs.nixlore.dev>
References: <193797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193797/commits/6126aee1869530886f52afe3ebed44c6faf3a675
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program builds and runs on macos.
---
 pkgs/tools/networking/goimapnotify/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/goimapnotify/default.nix b/pkgs/tools/networking/goimapnotify/default.nix
index c2581fe3485b..4193768c3110 100644
--- a/pkgs/tools/networking/goimapnotify/default.nix
+++ b/pkgs/tools/networking/goimapnotify/default.nix
@@ -24,7 +24,7 @@ buildGoModule rec {
       "Execute scripts on IMAP mailbox changes (new/deleted/updated messages) using IDLE";
     homepage = "https://gitlab.com/shackra/goimapnotify";
     license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ wohanley ];
   };
 }
