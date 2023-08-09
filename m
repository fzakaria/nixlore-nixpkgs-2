From: "CamoCatX" <69330490+CamoCatX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update hardened.nix
Date: Wed, 09 Aug 2023 02:18:39 +0000
Message-ID: <248060.patch.e90c4ba53d5b@nixpkgs.nixlore.dev>
In-Reply-To: <248060@nixpkgs.nixlore.dev>
References: <248060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248060/commits/e90c4ba53d5b075506ef7ac229fb7d610ff38eea
X-GitHub-Login: CamoCatX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/hardened.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index 41873c457fdc..35f20251ab11 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -117,5 +117,5 @@ with lib;
   # Disabling this so  an attacker cannot gain root access by passing init=/bin/sh as a kernel parameter.
   boot.loader.systemd-boot.editor = false;
   # Coredump gives infomation (sometimes sensitive) during crash, it also slows down the system.
-  systemd.coredump.enable = false; 
+  systemd.coredump.enable = false;
 }
