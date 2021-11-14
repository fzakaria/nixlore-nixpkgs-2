From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.PyChromecast: 9.3.1 -> 9.4.0
Date: Sun, 14 Nov 2021 07:48:32 +0000
Message-ID: <145875.patch.76e868c4e478@nixpkgs.nixlore.dev>
In-Reply-To: <145875@nixpkgs.nixlore.dev>
References: <145875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145875/commits/76e868c4e4781e653365af41e79aa82eafdc198d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pychromecast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pychromecast/default.nix b/pkgs/development/python-modules/pychromecast/default.nix
index 7b14497fce14..3abc26f43c16 100644
--- a/pkgs/development/python-modules/pychromecast/default.nix
+++ b/pkgs/development/python-modules/pychromecast/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "PyChromecast";
-  version = "9.3.1";
+  version = "9.4.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "a1d6807ae0fc455aaeecd2def87c31bb86679a2920cacfa7910db9c9db5085d4";
+    sha256 = "63c3cbae3c591e697b066925109fd55c6aa44729de032f90540e6bbac3de0474";
   };
 
   disabled = !isPy3k;
