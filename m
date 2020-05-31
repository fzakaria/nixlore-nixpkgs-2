From: "jakobrs" <jakobrs100@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libvirtd: correct spelling
Date: Sun, 31 May 2020 06:43:45 +0000
Message-ID: <89240.patch.3052b4eafba0@nixpkgs.nixlore.dev>
In-Reply-To: <89240@nixpkgs.nixlore.dev>
References: <89240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89240/commits/3052b4eafba0a69764bae24c8ad8e250fa1acfae
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

formally -> formerly
---
 nixos/modules/virtualisation/libvirtd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index f89e5d544b22..43b5fcfa8fae 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -114,7 +114,7 @@ in {
         Specifies the action to be done to / on the guests when the host boots.
         The "start" option starts all guests that were running prior to shutdown
         regardless of their autostart settings. The "ignore" option will not
-        start the formally running guest on boot. However, any guest marked as
+        start the formerly running guest on boot. However, any guest marked as
         autostart will still be automatically started by libvirtd.
       '';
     };
