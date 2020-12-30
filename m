From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.PyChromecast: add pythonImportsCheck
Date: Wed, 30 Dec 2020 12:29:17 +0000
Message-ID: <107964.patch.65d90a08f27d@nixpkgs.nixlore.dev>
In-Reply-To: <107964@nixpkgs.nixlore.dev>
References: <107964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107964/commits/65d90a08f27d75e12e7d064a5555337079f8baff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pychromecast/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pychromecast/default.nix b/pkgs/development/python-modules/pychromecast/default.nix
index 541dd962c08e..6e45eb2a626f 100644
--- a/pkgs/development/python-modules/pychromecast/default.nix
+++ b/pkgs/development/python-modules/pychromecast/default.nix
@@ -13,6 +13,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ requests zeroconf protobuf casttube ];
 
+  pythonImportsCheck = [ "pychromecast" ];
+
   meta = with lib; {
     description = "Library for Python to communicate with the Google Chromecast";
     homepage    = "https://github.com/home-assistant-libs/pychromecast";
