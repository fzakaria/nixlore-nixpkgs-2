From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Format
Date: Sun, 07 May 2023 22:41:26 +0000
Message-ID: <230588.patch.cdd69f959a69@nixpkgs.nixlore.dev>
In-Reply-To: <230588@nixpkgs.nixlore.dev>
References: <230588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230588/commits/cdd69f959a69ff30d813c1df827a28db25a07aeb
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules/importApply.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/lib/tests/modules/importApply.nix b/lib/tests/modules/importApply.nix
index 077227745a74..d3b893cb34e2 100644
--- a/lib/tests/modules/importApply.nix
+++ b/lib/tests/modules/importApply.nix
@@ -1,8 +1,5 @@
-{ lib, ... }: {
-  options.value = lib.mkOption {
-    default = 1;
-  };
-  imports = [
-    (lib.modules.importApply ./importApply-function.nix { foo = "abc"; })
-  ];
+{ lib, ... }:
+{
+  options.value = lib.mkOption { default = 1; };
+  imports = [ (lib.modules.importApply ./importApply-function.nix { foo = "abc"; }) ];
 }
