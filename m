From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sunpy: add missing checkInputs
Date: Wed, 11 Aug 2021 12:31:26 +0000
Message-ID: <133497.patch.0eeb08aa28b2@nixpkgs.nixlore.dev>
In-Reply-To: <133497@nixpkgs.nixlore.dev>
References: <133497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133497/commits/0eeb08aa28b2a5ed0497a90e2d33b0e5ed1de73b
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sunpy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sunpy/default.nix b/pkgs/development/python-modules/sunpy/default.nix
index 0079b44cfd35..7e8344daa45e 100644
--- a/pkgs/development/python-modules/sunpy/default.nix
+++ b/pkgs/development/python-modules/sunpy/default.nix
@@ -17,6 +17,7 @@
 , numpy
 , pandas
 , parfive
+, pytestCheckHook
 , pytest-astropy
 , pytest-mock
 , pytest-cov
@@ -67,6 +68,7 @@ buildPythonPackage rec {
 
   checkInputs = [
     hypothesis
+    pytestCheckHook
     pytest-astropy
     pytest-cov
     pytest-mock
