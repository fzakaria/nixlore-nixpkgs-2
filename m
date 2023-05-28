From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: 7.0.4 -> 7.0.5
Date: Sun, 28 May 2023 18:02:46 +0000
Message-ID: <234658.patch.0ba170d016ce@nixpkgs.nixlore.dev>
In-Reply-To: <234658@nixpkgs.nixlore.dev>
References: <234658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234658/commits/0ba170d016ce5d16ba76ca733b2df5898717ccc8
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.0.4 not officially released :(
https://www.kicad.org/blog/2023/05/KiCad-7.0.5-Release/
---
 .../science/electronics/kicad/versions.nix     | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/versions.nix b/pkgs/applications/science/electronics/kicad/versions.nix
index 56c633652a7f..f9f91856a98c 100644
--- a/pkgs/applications/science/electronics/kicad/versions.nix
+++ b/pkgs/applications/science/electronics/kicad/versions.nix
@@ -3,22 +3,22 @@
 {
   "kicad" = {
     kicadVersion = {
-      version =			"7.0.4";
+      version =			"7.0.5";
       src = {
-        rev =			"4faf1bf99feaa338516c3abe0726232557f2098d";
-        sha256 =		"0kxn4aaaw0n47avw4fvx2v6wp4vh2r7w9vw69f87aqas15w2x1gs";
+        rev =			"4d25ed10349077742994d7e985876b45a224a964";
+        sha256 =		"04mkvz4l6i8bb6mw4y0vmlkg2kvdhkj980w6y6sphb9xq8vzmcxs";
       };
     };
     libVersion = {
-      version =			"7.0.4";
+      version =			"7.0.5";
       libSources = {
-        symbols.rev =		"833e50e9cefa929c4e50259a7754040c6c89a262";
+        symbols.rev =		"22b3e34e9221d2fa165b6b5cccf5f162f070de01";
         symbols.sha256 =	"15100z8g4x28sxz8097ay1vxfxz2c4a1nvvzyx5vjfmhydwqwk49";
-        templates.rev =		"b9de2281e38524068703e6d4876999e323f8c735";
+        templates.rev =		"33cda687a1af1e1907a9fcb916010436df9ab1ae";
         templates.sha256 =	"1qi20mrsfn4fxmr1fyphmil2i9p2nzmwk5rlfchc5aq2194nj3lq";
-        footprints.rev =	"651238cdd56ea8ba601665eb754005d7eec4c89f";
-        footprints.sha256 =	"18w9l9fszbsq8gmfi0118f1m91q88cwijz4nyivyw824qk4vwx3f";
-        packages3d.rev =	"0cf4dc05de6369d653051c4c2800820bb5dabfaa";
+        footprints.rev =	"208252e63ade41c127b362c4cc676fd123dfeeb2";
+        footprints.sha256 =	"11d3mwmivi6rc778a2x118a5mk11d9mr8miadxmy1mbc41jbx2dh";
+        packages3d.rev =	"b7f731784124742a692008b3150662188ebc6193";
         packages3d.sha256 =	"1bzb6b7llzwabjkdd0xsyan0x8kihccap4gwvipzydfg7gm5fjxm";
       };
     };
