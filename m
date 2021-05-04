From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] profiles/all-hardware.nix: Add analogix-dp
Date: Tue, 04 May 2021 17:30:05 +0000
Message-ID: <121720.patch.82625705c624@nixpkgs.nixlore.dev>
In-Reply-To: <121720@nixpkgs.nixlore.dev>
References: <121720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121720/commits/82625705c624feb2aafabf7a0af8b64b4b036ec8
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it's being brought in implicitly by the other analogix driver,
let's be explicit, in case things change.
---
 nixos/modules/profiles/all-hardware.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index 04ee3af6600a..2371f21fa08f 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -96,6 +96,7 @@ in
       "xhci-pci-renesas"
 
       # Misc "weak" dependencies
+      "analogix-dp"
       "analogix-anx6345" # For DP or eDP (e.g. integrated display)
     ];
 
