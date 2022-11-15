From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.geopy: add format attribute
Date: Tue, 15 Nov 2022 22:18:05 +0000
Message-ID: <201381.patch.c92e3b8b3800@nixpkgs.nixlore.dev>
In-Reply-To: <201381@nixpkgs.nixlore.dev>
References: <201381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201381/commits/c92e3b8b3800a299c57c91e06c0318b0ff0461e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geopy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/geopy/default.nix b/pkgs/development/python-modules/geopy/default.nix
index c22f86fc43ef..22428ecacc17 100644
--- a/pkgs/development/python-modules/geopy/default.nix
+++ b/pkgs/development/python-modules/geopy/default.nix
@@ -12,6 +12,7 @@
 buildPythonPackage rec {
   pname = "geopy";
   version = "2.3.0";
+  format = "setuptools";
   disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
