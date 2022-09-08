From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python310Packages.bitcoinlib: 0.11.0 -> 0.11.2
Date: Thu, 08 Sep 2022 21:37:43 +0000
Message-ID: <190394.patch.0f43bd7fb7b2@nixpkgs.nixlore.dev>
In-Reply-To: <190394@nixpkgs.nixlore.dev>
References: <190394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190394/commits/0f43bd7fb7b291c4fe48593ea0219118bfce5b8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitcoinlib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bitcoinlib/default.nix b/pkgs/development/python-modules/bitcoinlib/default.nix
index f3eb86c7bbb1..afdb5e84b414 100644
--- a/pkgs/development/python-modules/bitcoinlib/default.nix
+++ b/pkgs/development/python-modules/bitcoinlib/default.nix
@@ -3,15 +3,15 @@
 let ext = if stdenv.isDarwin then "dylib" else "so";
 in buildPythonPackage rec {
   pname = "bitcoinlib";
-  version = "0.11.0";
+  version = "0.11.2";
 
   disabled = !isPy3k;
 
   src = fetchFromGitHub {
     owner  = "petertodd";
     repo   = "python-bitcoinlib";
-    rev    = "python-${pname}-v${version}";
-    sha256 = "0pwypd966zzivb37fvg4l6yr7ihplqnr1jwz9zm3biip7x89bdzm";
+    rev = "refs/tags/python-bitcoinlib-v${version}";
+    sha256 = "sha256-/VgCTN010W/Svdrs0mGA8W1YZnyTHhcaWJKgP/c8CN8=";
   };
 
   postPatch = ''
