From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotestfmt: 2.4.1 -> 2.5.0
Date: Sat, 17 Jun 2023 10:26:54 +0000
Message-ID: <238232.patch.b1bafa572619@nixpkgs.nixlore.dev>
In-Reply-To: <238232@nixpkgs.nixlore.dev>
References: <238232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238232/commits/b1bafa5726195990c16e581c71c9c030b975e184
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gotestfmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/gotestfmt/default.nix b/pkgs/development/tools/gotestfmt/default.nix
index 9c7819653169..0bd71fd5ea58 100644
--- a/pkgs/development/tools/gotestfmt/default.nix
+++ b/pkgs/development/tools/gotestfmt/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "gotestfmt";
-  version = "2.4.1";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "gotesttools";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-Rb/nIsHISzvqd+jJU4TNrHbailvgGEq4y0JuM9IdA3w=";
+    hash = "sha256-7mLn2axlHoXau9JtLhk1zwzhxkFGHgYPo7igI+IAsP4=";
   };
 
   vendorHash = null;
