From: "Gauvain 'GovanifY' Roussel-Tarbouriech" <gauvain@govanify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uefitool.new-engine: A59 -> A60
Date: Sat, 27 Aug 2022 19:34:20 +0000
Message-ID: <188528.patch.2b948ee0a4fb@nixpkgs.nixlore.dev>
In-Reply-To: <188528@nixpkgs.nixlore.dev>
References: <188528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188528/commits/2b948ee0a4fb4a607e3667900305ae25137b434d
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/uefitool/variants.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/uefitool/variants.nix b/pkgs/tools/system/uefitool/variants.nix
index adf4884e2af1..9437f6b40f72 100644
--- a/pkgs/tools/system/uefitool/variants.nix
+++ b/pkgs/tools/system/uefitool/variants.nix
@@ -3,8 +3,8 @@ let
   common = opts: libsForQt5.callPackage (import ./common.nix opts) {};
 in rec {
   new-engine = common rec {
-    version = "A59";
-    sha256 = "0m6hkj33vr75mrpjpdc0l38xv64kq73ph2mr2v9bs3wx4qlvg606";
+    version = "A60";
+    sha256 = "sha256-E99Mf2T6Bg4NsFXzFn4kNf602DmtiyBk6Vcj6JfOPR0=";
     installFiles = [ "UEFITool/UEFITool" "UEFIFind/UEFIFind" "UEFIExtract/UEFIExtract" ];
   };
   old-engine = common rec {
