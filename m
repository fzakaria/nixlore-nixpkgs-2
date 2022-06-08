From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] updated color patch
Date: Wed, 08 Jun 2022 17:12:03 +0000
Message-ID: <176930.patch.871ea2c4352d@nixpkgs.nixlore.dev>
In-Reply-To: <176930@nixpkgs.nixlore.dev>
References: <176930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176930/commits/871ea2c4352d0248b04925dd6cdd550e27c95a7f
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/foo2zjs/dell1250c-color-fix.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/drivers/foo2zjs/dell1250c-color-fix.patch b/pkgs/misc/drivers/foo2zjs/dell1250c-color-fix.patch
index 909ecb25cb1a..4cef4f00ab57 100644
--- a/pkgs/misc/drivers/foo2zjs/dell1250c-color-fix.patch
+++ b/pkgs/misc/drivers/foo2zjs/dell1250c-color-fix.patch
@@ -1,5 +1,5 @@
 diff --git a/PPD/Dell-1250c.ppd b/PPD/Dell-1250c.ppd
-index 828ecd6..032d6c8 100644
+index 828ecd6..98f49e1 100644
 --- a/PPD/Dell-1250c.ppd
 +++ b/PPD/Dell-1250c.ppd
 @@ -92,15 +92,15 @@
@@ -18,7 +18,7 @@ index 828ecd6..032d6c8 100644
 +*OpenUI *ColorModel/Color Mode: PickOne
 +*FoomaticRIPOption ColorModel: enum CmdLine A
 +*OrderDependency: 120 AnySetup *ColorModel
-+*DefaultColorModel: Color
++*DefaultColorModel: RGB
 +*ColorModel RGB/Color: "%% FoomaticRIPOptionSetting: ColorMode=Color"
 +*FoomaticRIPOptionSetting ColorModel=RGB: "-c "
 +*ColorModel Gray/Monochrome: "%% FoomaticRIPOptionSetting: ColorMode=Monochrome"
