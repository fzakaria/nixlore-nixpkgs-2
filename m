From: "Maxim Krivchikov" <maxim.krivchikov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] netsurf: use gtk3 for gtk ui
Date: Mon, 24 Aug 2020 13:27:31 +0000
Message-ID: <96177.patch.1525aabdce99@nixpkgs.nixlore.dev>
In-Reply-To: <96177@nixpkgs.nixlore.dev>
References: <96177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96177/commits/1525aabdce99e7dd53608f21abbb56857837ae56
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 694516f80a23..09da9b532cd0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4956,7 +4956,7 @@ in
     # or xterm -ti 340
     ui = "sixel";
 
-    uilib = if ui == "gtk" then "gtk" else "framebuffer";
+    uilib = if ui == "gtk" then "gtk3" else "framebuffer";
 
     SDL = if ui == "gtk" then null else if ui == "sixel" then SDL_sixel else SDL;
 
