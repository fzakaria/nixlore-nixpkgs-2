From: "Jess Schallenberg" <jess.schallenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/nftables: Remove whitespace in empty lines
Date: Sun, 02 May 2021 14:31:56 +0000
Message-ID: <121517.patch.c6dac757f0b4@nixpkgs.nixlore.dev>
In-Reply-To: <121517@nixpkgs.nixlore.dev>
References: <121517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121517/commits/c6dac757f0b4bef807263be4ebb196888631b699
X-GitHub-Login: jess-sch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... to make EditorConfig happy
---
 nixos/modules/services/networking/nftables.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index 1508518b8f09..c9edcd143636 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -14,7 +14,7 @@ in
         ''
           Whether to enable nftables.  nftables is a Linux-based packet
           filtering framework intended to replace frameworks like iptables.
-          
+
           This conflicts with the standard networking firewall, so make sure to
           disable it before using nftables.
 
@@ -23,10 +23,10 @@ in
           setup NAT for containers. This module disables the ip_tables kernel
           module, however Docker automatically loads the module. Please see [1]
           for more information.
-          
+
           There are other programs that use iptables internally too, such as
           libvirt. For information on how the two firewalls interact, see [2].
-          
+
           [1]: https://github.com/NixOS/nixpkgs/issues/24318#issuecomment-289216273
           [2]: https://wiki.nftables.org/wiki-nftables/index.php/Troubleshooting#Question_4._How_do_nftables_and_iptables_interact_when_used_on_the_same_system.3F
         '';
