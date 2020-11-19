From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opera: 68.0.3618.63 -> 72.0.3815.320
Date: Thu, 19 Nov 2020 07:52:34 +0000
Message-ID: <104250.patch.7a092ff8d6e8@nixpkgs.nixlore.dev>
In-Reply-To: <104250@nixpkgs.nixlore.dev>
References: <104250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104250/commits/7a092ff8d6e81db8df4f42f23b2a122f26712911
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/opera/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/opera/default.nix b/pkgs/applications/networking/browsers/opera/default.nix
index eefe7af26a1b..cb6e5eb68462 100644
--- a/pkgs/applications/networking/browsers/opera/default.nix
+++ b/pkgs/applications/networking/browsers/opera/default.nix
@@ -47,11 +47,11 @@ let
 in stdenv.mkDerivation rec {
 
   pname = "opera";
-  version = "68.0.3618.63";
+  version = "72.0.3815.320";
 
   src = fetchurl {
     url = "${mirror}/${version}/linux/${pname}-stable_${version}_amd64.deb";
-    sha256 = "1643043ywz94x2yr7xyw7krfq53iwkr8qxlbydzq6zb2zina7jxd";
+    sha256 = "1ba0v22dipfcaz1iksqgqzz24g1j7l0918phycjb7xka29vc832j";
   };
 
   unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
