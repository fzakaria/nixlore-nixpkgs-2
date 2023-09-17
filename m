From: =?utf-8?q?=E7=89=A7=E7=80=AC=E7=B4=85=E8=8E=89=E6=A0=96?= <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Apply suggestions from code review
Date: Sun, 17 Sep 2023 13:08:29 +0000
Message-ID: <255675.patch.0e624d24d997@nixpkgs.nixlore.dev>
In-Reply-To: <255675@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675/commits/0e624d24d9975fa9f79151c0de5b060e3701895f
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/programs/dolphin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
index f32738ce53bc..b4caf65f029d 100644
--- a/nixos/modules/programs/dolphin.nix
+++ b/nixos/modules/programs/dolphin.nix
@@ -29,7 +29,7 @@ in
       description = mdDoc ''
         Set the style for Dolphin.
 
-        This option should be used with `stylePackages` together.
+        This option should be used together with {option}`stylePackages`.
       '';
     };
 
@@ -48,7 +48,7 @@ in
       description = mdDoc ''
         Style packages for Dolphin.
 
-        This option should be used with `style` together.
+        This option should be used together with {option}`style`.
       '';
     };
 
