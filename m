From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] waydroid: build with format other
Date: Sun, 31 Jul 2022 02:14:49 +0000
Message-ID: <184061.patch.5b5df09987cc@nixpkgs.nixlore.dev>
In-Reply-To: <184061@nixpkgs.nixlore.dev>
References: <184061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184061/commits/5b5df09987cc53932b3fc85481d649ac42dfde6b
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/waydroid/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/waydroid/default.nix b/pkgs/os-specific/linux/waydroid/default.nix
index c9298ecec4e2..74f32cd85991 100644
--- a/pkgs/os-specific/linux/waydroid/default.nix
+++ b/pkgs/os-specific/linux/waydroid/default.nix
@@ -17,6 +17,7 @@
 python3Packages.buildPythonApplication rec {
   pname = "waydroid";
   version = "1.3.0";
+  format = "other";
 
   src = fetchFromGitHub {
     owner = pname;
