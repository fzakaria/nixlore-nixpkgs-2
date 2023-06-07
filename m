From: "Manu [tennox]" <tennox+git@txlab.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] task-keeper: 0.13.1 -> 0.25.0
Date: Wed, 07 Jun 2023 20:24:41 +0000
Message-ID: <236516.patch.3ac992f61382@nixpkgs.nixlore.dev>
In-Reply-To: <236516@nixpkgs.nixlore.dev>
References: <236516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236516/commits/3ac992f61382dda52b21b288adc52358772586a9
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/task-keeper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/task-keeper/default.nix b/pkgs/tools/misc/task-keeper/default.nix
index 17a346b13cc4..01f9d756b403 100644
--- a/pkgs/tools/misc/task-keeper/default.nix
+++ b/pkgs/tools/misc/task-keeper/default.nix
@@ -2,13 +2,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "task-keeper";
-  version = "0.13.1";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "tennox"; # Using my fork because of https://github.com/linux-china/task-keeper/pull/5
     repo = "task-keeper";
-    rev = "2a793dd7082259eab084f62bfd3a281f93c82a74";
-    hash = "sha256-oPdg8abAM+uSzx0OhRjDlTf4GdfmT9ALqTaH8u/9PUk=";
+    rev = "4e39d65d01c44b44ae9876d8a3cb37066ce9f3f7";
+    hash = "sha256-l/sqYuFrSDJN4Y9NN2fpkEI7AWctezLRi/pNAkPmHRk=";
   };
 
   cargoLock = {
