From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.tatsu: 5.7.1 -> 5.7.2
Date: Sat, 11 Dec 2021 15:25:12 +0000
Message-ID: <150264.patch.f16d820bdfc3@nixpkgs.nixlore.dev>
In-Reply-To: <150264@nixpkgs.nixlore.dev>
References: <150264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150264/commits/f16d820bdfc3e04cc626c4c79d8bfacebaec566c
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tatsu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tatsu/default.nix b/pkgs/development/python-modules/tatsu/default.nix
index 789e054dbb06..75bed6510f5f 100644
--- a/pkgs/development/python-modules/tatsu/default.nix
+++ b/pkgs/development/python-modules/tatsu/default.nix
@@ -5,7 +5,7 @@
 
 buildPythonPackage rec {
   pname = "tatsu";
-  version = "5.7.1";
+  version = "5.7.2";
   # upstream only supports 3.10+
   disabled = pythonOlder "3.10";
 
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "neogeny";
     repo = "TatSu";
     rev = "v${version}";
-    sha256 = "12ljff6l29q92625pgsg4f7xf4dz6iz1c3zdkzz188s4lnwpy8b8";
+    sha256 = "1gwc8hkpyhn1153x875dak2yq1h3mh382vnzf8ylx9q2dyw2ig2c";
   };
 
   nativeBuildInputs = [ pytest-runner ];
