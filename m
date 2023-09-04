From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/terminfo: Add terminfo outputs for rio & tmux
Date: Mon, 04 Sep 2023 23:10:35 +0000
Message-ID: <253334.patch.6fdc291d5ae3@nixpkgs.nixlore.dev>
In-Reply-To: <253334@nixpkgs.nixlore.dev>
References: <253334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253334/commits/6fdc291d5ae37d9e7de89f44eb28c4806e694d8b
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/terminfo.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/terminfo.nix b/nixos/modules/config/terminfo.nix
index 82f9ae48372af..403f2f3a35569 100644
--- a/nixos/modules/config/terminfo.nix
+++ b/nixos/modules/config/terminfo.nix
@@ -22,9 +22,11 @@ with lib;
       foot
       kitty
       mtm
+      rio
       rxvt-unicode-unwrapped
       rxvt-unicode-unwrapped-emoji
       termite
+      tmux
       wezterm
     ]));
 
