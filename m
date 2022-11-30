From: "tpob" <tpob@tpob.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] radian: 0.5.11 -> 0.6.4
Date: Wed, 30 Nov 2022 08:36:24 +0000
Message-ID: <203725.patch.adbe20745408@nixpkgs.nixlore.dev>
In-Reply-To: <203725@nixpkgs.nixlore.dev>
References: <203725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203725/commits/adbe207454083ff61ca6a0f95ba455297c06a237
X-GitHub-Login: TTTPOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/radian/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
index 9f1f44145c9e..c15a0058740a 100644
--- a/pkgs/development/python-modules/radian/default.nix
+++ b/pkgs/development/python-modules/radian/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "radian";
-  version = "0.5.11";
+  version = "0.6.4";
 
   src = fetchFromGitHub {
     owner = "randy3k";
     repo = pname;
-    rev = "c1579e6b3fa1c302961d08debe17232127616b9b";
-    sha256 = "SAVZgdLv7DZNwfvbu98m3cSZuv/XrRRZXHTT+58z8Ao=";
+    rev = "v${version}";
+    sha256 = "QEHVdyVgsZxvs+d+xeeJqwx531+6e0uPi1J3t+hJ0d0=";
   };
 
   postPatch = ''
