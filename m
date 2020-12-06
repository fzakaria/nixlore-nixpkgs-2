From: "Justin Evankovich" <justinevankovich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] Remove trailing whitespace from filesystems.nix
Date: Sun, 06 Dec 2020 01:04:49 +0000
Message-ID: <106031.patch.e95eefb7fde6@nixpkgs.nixlore.dev>
In-Reply-To: <106031@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031/commits/e95eefb7fde6784ac6317d5350137856e0bc735d
X-GitHub-Login: jevankovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 4f8cf2d8da90..daf0364a3e70 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -135,7 +135,7 @@ let
         # (same here)
         else if config.fsType == "reiserfs" then "-q"
         else null;
-      extraOptions = 
+      extraOptions =
         optional config.autoResize "x-nixos.autoresize" ++
         optional config.autoExpand "x-nixos.autoexpand";
     in {
