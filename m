From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.smbus2: add format
Date: Sat, 26 Aug 2023 08:07:50 +0000
Message-ID: <251541.patch.1498e72925aa@nixpkgs.nixlore.dev>
In-Reply-To: <251541@nixpkgs.nixlore.dev>
References: <251541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251541/commits/1498e72925aa36b4fb3f3656869df6033bf964d1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smbus2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/smbus2/default.nix b/pkgs/development/python-modules/smbus2/default.nix
index 3f21bdf0acfd6..ffeaf141a1fd1 100644
--- a/pkgs/development/python-modules/smbus2/default.nix
+++ b/pkgs/development/python-modules/smbus2/default.nix
@@ -8,6 +8,7 @@
 buildPythonPackage rec {
   pname = "smbus2";
   version = "0.4.3";
+  format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
