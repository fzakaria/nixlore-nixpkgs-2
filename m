From: "Zach Oglesby" <zach@oglesby.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] URI support for Obsidian
Date: Sat, 12 Mar 2022 23:10:36 +0000
Message-ID: <163917.patch.9ec3b5474589@nixpkgs.nixlore.dev>
In-Reply-To: <163917@nixpkgs.nixlore.dev>
References: <163917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163917/commits/9ec3b547458900e94fda0e73a41cc83b88cb36f7
X-GitHub-Login: zoglesby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/obsidian/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
index 67a0939ddab9..eec7e9c46633 100644
--- a/pkgs/applications/misc/obsidian/default.nix
+++ b/pkgs/applications/misc/obsidian/default.nix
@@ -49,7 +49,7 @@ let
       desktopName = "Obsidian";
       comment = "Knowledge base";
       icon = "obsidian";
-      exec = "obsidian";
+      exec = "obsidian %u";
       categories = [ "Office" ];
     };
 
