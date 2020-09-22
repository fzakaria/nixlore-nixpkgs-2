From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iosevka-*: Add all Iosevka build plans, incl. Aile, Etoile, and Sparkle
Date: Tue, 22 Sep 2020 18:44:11 +0000
Message-ID: <98489.patch.8840a79301c7@nixpkgs.nixlore.dev>
In-Reply-To: <98489@nixpkgs.nixlore.dev>
References: <98489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98489/commits/8840a79301c72146e17f50ecee5c1b38ebe50fe3
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 57 +++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c111685ca01b..f1e94d2548da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19025,6 +19025,63 @@ in
   inriafonts = callPackage ../data/fonts/inriafonts { };
 
   iosevka = callPackage ../data/fonts/iosevka {};
+  iosevka-aile               = callPackage ../data/fonts/iosevka { set = "aile"; };
+  iosevka-curly              = callPackage ../data/fonts/iosevka { set = "curly"; };
+  iosevka-curly-slab         = callPackage ../data/fonts/iosevka { set = "curly-slab"; };
+  iosevka-etoile             = callPackage ../data/fonts/iosevka { set = "etoile"; };
+  iosevka-fixed              = callPackage ../data/fonts/iosevka { set = "fixed"; };
+  iosevka-fixed-curly        = callPackage ../data/fonts/iosevka { set = "fixed-curly"; };
+  iosevka-fixed-curly-slab   = callPackage ../data/fonts/iosevka { set = "fixed-curly-slab"; };
+  iosevka-fixed-slab         = callPackage ../data/fonts/iosevka { set = "fixed-slab"; };
+  iosevka-fixed-ss01         = callPackage ../data/fonts/iosevka { set = "fixed-ss01"; };
+  iosevka-fixed-ss02         = callPackage ../data/fonts/iosevka { set = "fixed-ss02"; };
+  iosevka-fixed-ss03         = callPackage ../data/fonts/iosevka { set = "fixed-ss03"; };
+  iosevka-fixed-ss04         = callPackage ../data/fonts/iosevka { set = "fixed-ss04"; };
+  iosevka-fixed-ss05         = callPackage ../data/fonts/iosevka { set = "fixed-ss05"; };
+  iosevka-fixed-ss06         = callPackage ../data/fonts/iosevka { set = "fixed-ss06"; };
+  iosevka-fixed-ss07         = callPackage ../data/fonts/iosevka { set = "fixed-ss07"; };
+  iosevka-fixed-ss08         = callPackage ../data/fonts/iosevka { set = "fixed-ss08"; };
+  iosevka-fixed-ss09         = callPackage ../data/fonts/iosevka { set = "fixed-ss09"; };
+  iosevka-fixed-ss10         = callPackage ../data/fonts/iosevka { set = "fixed-ss10"; };
+  iosevka-fixed-ss11         = callPackage ../data/fonts/iosevka { set = "fixed-ss11"; };
+  iosevka-fixed-ss12         = callPackage ../data/fonts/iosevka { set = "fixed-ss12"; };
+  iosevka-fixed-ss13         = callPackage ../data/fonts/iosevka { set = "fixed-ss13"; };
+  iosevka-fixed-ss14         = callPackage ../data/fonts/iosevka { set = "fixed-ss14"; };
+  iosevka-slab               = callPackage ../data/fonts/iosevka { set = "slab"; };
+  iosevka-sparkle            = callPackage ../data/fonts/iosevka { set = "sparkle"; };
+  iosevka-ss01               = callPackage ../data/fonts/iosevka { set = "ss01"; };
+  iosevka-ss02               = callPackage ../data/fonts/iosevka { set = "ss02"; };
+  iosevka-ss03               = callPackage ../data/fonts/iosevka { set = "ss03"; };
+  iosevka-ss04               = callPackage ../data/fonts/iosevka { set = "ss04"; };
+  iosevka-ss05               = callPackage ../data/fonts/iosevka { set = "ss05"; };
+  iosevka-ss06               = callPackage ../data/fonts/iosevka { set = "ss06"; };
+  iosevka-ss07               = callPackage ../data/fonts/iosevka { set = "ss07"; };
+  iosevka-ss08               = callPackage ../data/fonts/iosevka { set = "ss08"; };
+  iosevka-ss09               = callPackage ../data/fonts/iosevka { set = "ss09"; };
+  iosevka-ss10               = callPackage ../data/fonts/iosevka { set = "ss10"; };
+  iosevka-ss11               = callPackage ../data/fonts/iosevka { set = "ss11"; };
+  iosevka-ss12               = callPackage ../data/fonts/iosevka { set = "ss12"; };
+  iosevka-ss13               = callPackage ../data/fonts/iosevka { set = "ss13"; };
+  iosevka-ss14               = callPackage ../data/fonts/iosevka { set = "ss14"; };
+  iosevka-term               = callPackage ../data/fonts/iosevka { set = "term"; };
+  iosevka-term-curly         = callPackage ../data/fonts/iosevka { set = "term-curly"; };
+  iosevka-term-curly-slab    = callPackage ../data/fonts/iosevka { set = "term-curly-slab"; };
+  iosevka-term-slab          = callPackage ../data/fonts/iosevka { set = "term-slab"; };
+  iosevka-term-ss01          = callPackage ../data/fonts/iosevka { set = "term-ss01"; };
+  iosevka-term-ss02          = callPackage ../data/fonts/iosevka { set = "term-ss02"; };
+  iosevka-term-ss03          = callPackage ../data/fonts/iosevka { set = "term-ss03"; };
+  iosevka-term-ss04          = callPackage ../data/fonts/iosevka { set = "term-ss04"; };
+  iosevka-term-ss05          = callPackage ../data/fonts/iosevka { set = "term-ss05"; };
+  iosevka-term-ss06          = callPackage ../data/fonts/iosevka { set = "term-ss06"; };
+  iosevka-term-ss07          = callPackage ../data/fonts/iosevka { set = "term-ss07"; };
+  iosevka-term-ss08          = callPackage ../data/fonts/iosevka { set = "term-ss08"; };
+  iosevka-term-ss09          = callPackage ../data/fonts/iosevka { set = "term-ss09"; };
+  iosevka-term-ss10          = callPackage ../data/fonts/iosevka { set = "term-ss10"; };
+  iosevka-term-ss11          = callPackage ../data/fonts/iosevka { set = "term-ss11"; };
+  iosevka-term-ss12          = callPackage ../data/fonts/iosevka { set = "term-ss12"; };
+  iosevka-term-ss13          = callPackage ../data/fonts/iosevka { set = "term-ss13"; };
+  iosevka-term-ss14          = callPackage ../data/fonts/iosevka { set = "term-ss14"; };
+
   iosevka-bin = callPackage ../data/fonts/iosevka/bin.nix {};
 
   ipafont = callPackage ../data/fonts/ipafont {};
