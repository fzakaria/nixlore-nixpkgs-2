From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygmt: fix build
Date: Sun, 22 Jan 2023 18:56:34 +0000
Message-ID: <212154.patch.b56418cbcb6f@nixpkgs.nixlore.dev>
In-Reply-To: <212154@nixpkgs.nixlore.dev>
References: <212154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212154/commits/b56418cbcb6fcce17f8ced91ed2f2581b3c1c8b3
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygmt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pygmt/default.nix b/pkgs/development/python-modules/pygmt/default.nix
index 9b6e8d6c2cae..43f6b2073211 100644
--- a/pkgs/development/python-modules/pygmt/default.nix
+++ b/pkgs/development/python-modules/pygmt/default.nix
@@ -18,6 +18,7 @@
 buildPythonPackage rec {
   pname = "pygmt";
   version = "0.8.0";
+  format = "pyproject";
 
   disabled = pythonOlder "3.6";
 
