From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/moonraker: Add zhaofengli as maintainer
Date: Sat, 19 Nov 2022 20:47:14 +0000
Message-ID: <201963.patch.ce86df4a2164@nixpkgs.nixlore.dev>
In-Reply-To: <201963@nixpkgs.nixlore.dev>
References: <201963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201963/commits/ce86df4a2164c568e73f866eca0174f4ac121d0e
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/moonraker.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/moonraker.nix b/nixos/modules/services/misc/moonraker.nix
index 62064b5d90fb..574df6d09ab0 100644
--- a/nixos/modules/services/misc/moonraker.nix
+++ b/nixos/modules/services/misc/moonraker.nix
@@ -184,5 +184,6 @@ in {
   meta.maintainers = with maintainers; [
     cab404
     vtuan10
+    zhaofengli
   ];
 }
