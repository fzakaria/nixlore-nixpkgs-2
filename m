From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.radian: 0.6.4 -> 0.6.5
Date: Tue, 18 Apr 2023 08:59:47 +0000
Message-ID: <226823.patch.79788c71816f@nixpkgs.nixlore.dev>
In-Reply-To: <226823@nixpkgs.nixlore.dev>
References: <226823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226823/commits/79788c71816f3b7d4d761504ef17a04a2421a6f2
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/randy3k/radian/compare/v0.6.4...v0.6.5
Changelog: https://github.com/randy3k/radian/blob/master/CHANGELOG.md
---
 pkgs/development/python-modules/radian/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
index d348c6e0c561..de60c93f9f8a 100644
--- a/pkgs/development/python-modules/radian/default.nix
+++ b/pkgs/development/python-modules/radian/default.nix
@@ -18,13 +18,13 @@
 
 buildPythonPackage rec {
   pname = "radian";
-  version = "0.6.4";
+  version = "0.6.5";
 
   src = fetchFromGitHub {
     owner = "randy3k";
     repo = pname;
     rev = "v${version}";
-    sha256 = "QEHVdyVgsZxvs+d+xeeJqwx531+6e0uPi1J3t+hJ0d0=";
+    sha256 = "iuD4EkGZ1GwNxR8Gpg9ANe3lMHJYZ/Q/RyuN6vZZWME=";
   };
 
   postPatch = ''
