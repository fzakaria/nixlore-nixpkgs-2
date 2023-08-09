From: "CamoCatX" <69330490+CamoCatX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update hardened.nix
Date: Wed, 09 Aug 2023 02:18:38 +0000
Message-ID: <248060.patch.c359412c27c7@nixpkgs.nixlore.dev>
In-Reply-To: <248060@nixpkgs.nixlore.dev>
References: <248060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248060/commits/c359412c27c7028a52493c50994b0e7c0a0a18b3
X-GitHub-Login: CamoCatX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/hardened.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index 3f93017a89f9..41873c457fdc 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -118,4 +118,4 @@ with lib;
   boot.loader.systemd-boot.editor = false;
   # Coredump gives infomation (sometimes sensitive) during crash, it also slows down the system.
   systemd.coredump.enable = false; 
-}  
+}
