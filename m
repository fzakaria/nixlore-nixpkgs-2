From: "yswtrue" <a365039311@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix missing file
Date: Sun, 26 Mar 2023 18:24:46 +0000
Message-ID: <223287.patch.e6af4588f025@nixpkgs.nixlore.dev>
In-Reply-To: <223287@nixpkgs.nixlore.dev>
References: <223287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223287/commits/e6af4588f02543f032cb6c19f7447d11267df520
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9ce78c9eb124..7a3187fcb7ef 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -148,6 +148,7 @@
   ./programs/cdemu.nix
   ./programs/cfs-zen-tweaks.nix
   ./programs/chromium.nix
+  ./programs/clash-verge.nix
   ./programs/cnping.nix
   ./programs/command-not-found/command-not-found.nix
   ./programs/criu.nix
