From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/tools: comment about libinput
Date: Sat, 24 Oct 2020 15:37:21 +0000
Message-ID: <101565.patch.0ae904dc443c@nixpkgs.nixlore.dev>
In-Reply-To: <101565@nixpkgs.nixlore.dev>
References: <101565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101565/commits/0ae904dc443c6f161139e3fdb2519a5129dc5b6b
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9f1a43cefa1f6711a4f5aa6bc2f093178420c19c)
---
 nixos/modules/installer/tools/tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index dd7d586780db..0ac9d216fa4e 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -165,7 +165,7 @@ in
         # services.xserver.layout = "us";
         # services.xserver.xkbOptions = "eurosign:e";
 
-        # Enable touchpad support.
+        # Enable touchpad support (enabled default in most desktopManager).
         # services.xserver.libinput.enable = true;
 
         # Enable the KDE Desktop Environment.
