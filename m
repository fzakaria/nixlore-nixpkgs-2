From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlife: 6.7.5 -> 6.7.6
Date: Thu, 28 Oct 2021 03:31:31 +0000
Message-ID: <143290.patch.73892924e0b9@nixpkgs.nixlore.dev>
In-Reply-To: <143290@nixpkgs.nixlore.dev>
References: <143290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143290/commits/73892924e0b9b75b236713b2ded962df2153fc31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/xlife/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/xlife/default.nix b/pkgs/applications/graphics/xlife/default.nix
index 482134269d2b..94c2aa949ad7 100644
--- a/pkgs/applications/graphics/xlife/default.nix
+++ b/pkgs/applications/graphics/xlife/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation {
   pname = "xlife";
-  version = "6.7.5";
+  version = "6.7.6";
 
   src = fetchsvn {
     url = "https://svn.code.sf.net/p/xlife-cal/xlife/trunk";
     rev = "365";
-    sha256 = "1gadlcp32s179kd7ypxr8cymd6s060p6z4c2vnx94i8bmiw3nn8h";
+    sha256 = "sha256-EFk7eKwLRZK63YKRby4wQJtWPUO5X3/aTCdoMS6jTb0=";
   };
 
   nativeBuildInputs = with xorg; [ imake gccmakedep ];
