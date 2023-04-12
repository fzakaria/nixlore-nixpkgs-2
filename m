From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.zipstream-ng: add format
Date: Wed, 12 Apr 2023 09:39:23 +0000
Message-ID: <225870.patch.d008dd2b7700@nixpkgs.nixlore.dev>
In-Reply-To: <225870@nixpkgs.nixlore.dev>
References: <225870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225870/commits/d008dd2b7700ce4245a56db6d3ddf716a7e38d60
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zipstream-ng/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/zipstream-ng/default.nix b/pkgs/development/python-modules/zipstream-ng/default.nix
index adda2d960d1c..35708162ff1f 100644
--- a/pkgs/development/python-modules/zipstream-ng/default.nix
+++ b/pkgs/development/python-modules/zipstream-ng/default.nix
@@ -8,8 +8,10 @@
 buildPythonPackage rec {
   pname = "zipstream-ng";
   version = "1.5.0";
+  format = "setuptools";
 
   disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "pR0Ps";
     repo = "zipstream-ng";
