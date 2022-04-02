From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.easygui: 0.98.2 -> 0.98.3
Date: Sat, 02 Apr 2022 18:04:42 +0000
Message-ID: <166952.patch.ca75d76df4a6@nixpkgs.nixlore.dev>
In-Reply-To: <166952@nixpkgs.nixlore.dev>
References: <166952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166952/commits/ca75d76df4a64ed9781b7a86c86c6e8d46e79d27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/easygui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/easygui/default.nix b/pkgs/development/python-modules/easygui/default.nix
index 108c5287eb6e..ce4d99e45177 100644
--- a/pkgs/development/python-modules/easygui/default.nix
+++ b/pkgs/development/python-modules/easygui/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "easygui";
-  version = "0.98.2";
+  version = "0.98.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "073f728ca88a77b74f404446fb8ec3004945427677c5618bd00f70c1b999fef2";
+    sha256 = "sha256-1lP/ee4fQvY7WgkPL5jOAjNdhq2JY7POJmGAXK/pmgQ=";
   };
 
   postPatch = ''
