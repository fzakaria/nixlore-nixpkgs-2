From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyvips: 2.1.16 -> 2.2.0
Date: Tue, 19 Apr 2022 09:34:48 +0000
Message-ID: <169300.patch.f1990551d50e@nixpkgs.nixlore.dev>
In-Reply-To: <169300@nixpkgs.nixlore.dev>
References: <169300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169300/commits/f1990551d50ed59fb0ebcd2b9084b26af03d36e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvips/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvips/default.nix b/pkgs/development/python-modules/pyvips/default.nix
index b25d9d3b5ae4..771079e69183 100644
--- a/pkgs/development/python-modules/pyvips/default.nix
+++ b/pkgs/development/python-modules/pyvips/default.nix
@@ -3,11 +3,11 @@
 
 buildPythonPackage rec {
   pname = "pyvips";
-  version = "2.1.16";
+  version = "2.2.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "654c03014a15f846786807a2ece6f525a8fec883d1c857742c8e37da149a81ed";
+    sha256 = "sha256-64ywtXxTOkBLKwDqTayVtwgeSIgPmNwhRuwSFmMMB1M=";
   };
 
   nativeBuildInputs = [ pytest-runner pkgconfig pkg-config ];
