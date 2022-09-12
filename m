From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnamon.warpinator: 1.2.14 -> 21
Date: Mon, 12 Sep 2022 13:43:46 +0000
Message-ID: <190934.patch.8a8e6b2b5a92@nixpkgs.nixlore.dev>
In-Reply-To: <190934@nixpkgs.nixlore.dev>
References: <190934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190934/commits/8a8e6b2b5a92f661da37e61fb4a7f91ff8bea80b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/warpinator/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/cinnamon/warpinator/default.nix b/pkgs/desktops/cinnamon/warpinator/default.nix
index a720c2fb4cbe..39f759a95e02 100644
--- a/pkgs/desktops/cinnamon/warpinator/default.nix
+++ b/pkgs/desktops/cinnamon/warpinator/default.nix
@@ -14,15 +14,15 @@
 
 python3.pkgs.buildPythonApplication rec  {
   pname = "warpinator";
-  version = "1.2.14";
+  version = "21";
 
   format = "other";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = pname;
-    rev = version;
-    hash = "sha256-0OmrviDti843c+nvpt7ennSrso0PD7eZOJ94JiWJT58=";
+    rev = "refs/tags/master.mint${version}";
+    hash = "sha256-wd6gNQ6+Jj5PiSySzeWrT7Ab+vzzea+2Jzk3Z4oY8mA=";
   };
 
   nativeBuildInputs = [
