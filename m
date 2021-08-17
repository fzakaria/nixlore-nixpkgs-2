From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.hcloud: 1.13.0 -> 1.16.0
Date: Tue, 17 Aug 2021 08:30:10 +0000
Message-ID: <134410.patch.01bac7d8ae24@nixpkgs.nixlore.dev>
In-Reply-To: <134410@nixpkgs.nixlore.dev>
References: <134410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134410/commits/01bac7d8ae24bcec35fe6d05bd2e0835ff89ebe6
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hcloud/default.nix b/pkgs/development/python-modules/hcloud/default.nix
index 8f359d39e2d8..650950407e90 100644
--- a/pkgs/development/python-modules/hcloud/default.nix
+++ b/pkgs/development/python-modules/hcloud/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage rec {
   pname = "hcloud";
-  version = "1.13.0";
+  version = "1.16.0";
   disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0f84nwr3ddzivlnswwmhvm3lgq9fy3n7nryy93xqpk5nxcd1ybpn";
+    sha256 = "1k20ivs27g2fv4cwr1j9nxc47xd47rlpd08ay8vy9krvv5blbff8";
   };
 
   propagatedBuildInputs = [ future requests python-dateutil ];
