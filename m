From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] iosevka-comfy: Add missing variants
Date: Fri, 16 Sep 2022 08:14:53 +0000
Message-ID: <191459.patch.e7b76b9153dc@nixpkgs.nixlore.dev>
In-Reply-To: <191459@nixpkgs.nixlore.dev>
References: <191459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191459/commits/e7b76b9153dcfecc19e659dd491c709864fc4f4a
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/iosevka/comfy.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/fonts/iosevka/comfy.nix b/pkgs/data/fonts/iosevka/comfy.nix
index 699437bfde3c..2414a6f4aa14 100644
--- a/pkgs/data/fonts/iosevka/comfy.nix
+++ b/pkgs/data/fonts/iosevka/comfy.nix
@@ -8,10 +8,12 @@ let
     "comfy-duo"
     # The compact, serif set:
     "comfy-motion"
+    "comfy-motion-fixed"
     "comfy-motion-duo"
     # The wide, sans-serif set:
     "comfy-wide"
     "comfy-wide-fixed"
+    "comfy-wide-duo"
   ];
   version = "1.0.0";
   src = fetchFromSourcehut {
