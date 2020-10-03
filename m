From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python27Packages.pytest-twisted: 1.12 -> 1.13.2
Date: Sat, 03 Oct 2020 22:05:53 +0000
Message-ID: <99513.patch.79d98706cdfa@nixpkgs.nixlore.dev>
In-Reply-To: <99513@nixpkgs.nixlore.dev>
References: <99513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99513/commits/79d98706cdfa9be24526a9b00cc5fd3698242ed6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-twisted/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-twisted/default.nix b/pkgs/development/python-modules/pytest-twisted/default.nix
index 6bdf1089d5d5..19e1091c8c76 100644
--- a/pkgs/development/python-modules/pytest-twisted/default.nix
+++ b/pkgs/development/python-modules/pytest-twisted/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pytest-twisted";
-  version = "1.12";
+  version = "1.13.2";
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "bb9af117c5c6063d9ef20ffdf2fa297caaf57de5a687e4d3607db7b0a6f74fea";
+    sha256 = "cee2320becc5625050ab221b8f38533e636651a24644612f4726891fdf1f1847";
   };
 
   propagatedBuildInputs = [ greenlet pytest decorator ];
