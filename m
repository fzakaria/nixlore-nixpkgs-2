From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ospd-openvas: 22.5.0 -> 22.5.1
Date: Thu, 18 May 2023 10:53:13 +0000
Message-ID: <232597.patch.4515ff7c4061@nixpkgs.nixlore.dev>
In-Reply-To: <232597@nixpkgs.nixlore.dev>
References: <232597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232597/commits/4515ff7c40614d43e0ee1abeb77b4dc0b68ff482
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/greenbone/ospd-openvas/compare/refs/tags/v22.5.0...v22.5.1

Changelog: https://github.com/greenbone/ospd-openvas/blob/22.5.1/CHANGELOG.md
---
 pkgs/tools/security/ospd-openvas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/ospd-openvas/default.nix b/pkgs/tools/security/ospd-openvas/default.nix
index 2122e8deda10..6420cce2cdf1 100644
--- a/pkgs/tools/security/ospd-openvas/default.nix
+++ b/pkgs/tools/security/ospd-openvas/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "ospd-openvas";
-  version = "22.5.0";
+  version = "22.5.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "ospd-openvas";
     rev = "refs/tags/v${version}";
-    hash = "sha256-1dzpS5Hov+48BYOkPicVk1duaNM5ueXNr7UKg6aPoZA=";
+    hash = "sha256-7B/SLdOKxdFdW0ysuxgJm1xaTJuM0FPaloRn46rxY6A=";
   };
 
   pythonRelaxDeps = [
