From: "Jess Schallenberg" <jess.schallenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/nftables: Remove whitespace in line 21
Date: Sun, 02 May 2021 14:31:54 +0000
Message-ID: <121517.patch.5f8af0994549@nixpkgs.nixlore.dev>
In-Reply-To: <121517@nixpkgs.nixlore.dev>
References: <121517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121517/commits/5f8af099454928d858e3ebf559475873ab0f5c1e
X-GitHub-Login: jess-sch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make the EditorConfig check pass
---
 nixos/modules/services/networking/nftables.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index df54f71cd72b..2f74592d6e29 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -18,7 +18,7 @@ in
           If you use both the standard networking firewall and nftables,
           you may have conflicting rules. Please see [1] for more information
           on how iptables and nftables interact with each other.
-          
+
           Be aware that some applications (in particular, Docker and libvirt)
           will load iptables themselves if it not already loaded.
 
