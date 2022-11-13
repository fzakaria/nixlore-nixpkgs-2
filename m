From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.nbsphinx: add format attribute
Date: Sun, 13 Nov 2022 17:07:04 +0000
Message-ID: <201051.patch.0fab17bc0f50@nixpkgs.nixlore.dev>
In-Reply-To: <201051@nixpkgs.nixlore.dev>
References: <201051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201051/commits/0fab17bc0f50ac45dd48d5366da2a3cbdf67c637
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbsphinx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/nbsphinx/default.nix b/pkgs/development/python-modules/nbsphinx/default.nix
index 724cef323f27..060184fa2a7a 100644
--- a/pkgs/development/python-modules/nbsphinx/default.nix
+++ b/pkgs/development/python-modules/nbsphinx/default.nix
@@ -13,6 +13,7 @@
 buildPythonPackage rec {
   pname = "nbsphinx";
   version = "0.8.10";
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
