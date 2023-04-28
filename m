From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.ds-store: normalize pname
Date: Fri, 28 Apr 2023 22:51:15 +0000
Message-ID: <228814.patch.6fcae952c1cc@nixpkgs.nixlore.dev>
In-Reply-To: <228814@nixpkgs.nixlore.dev>
References: <228814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228814/commits/6fcae952c1cceea0f28088d04e22e687f6be82a7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ds-store/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ds-store/default.nix b/pkgs/development/python-modules/ds-store/default.nix
index 5afa341942e9..e3fc9a695543 100644
--- a/pkgs/development/python-modules/ds-store/default.nix
+++ b/pkgs/development/python-modules/ds-store/default.nix
@@ -6,13 +6,13 @@
 }:
 
 buildPythonPackage rec {
-  pname = "ds_store";
+  pname = "ds-store";
   version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "al45tair";
     repo = pname;
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     sha256 = "1zmhnz110dvisydp5h6s0ry2v9qf4rgr60xhhlak0c66zpvlkkl0";
   };
 
