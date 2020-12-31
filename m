From: "Justin Charette" <charetjc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio: 5.0.3 -> 5.0.4
Date: Thu, 31 Dec 2020 18:28:28 +0000
Message-ID: <108066.patch.8bcb2fc800cd@nixpkgs.nixlore.dev>
In-Reply-To: <108066@nixpkgs.nixlore.dev>
References: <108066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108066/commits/8bcb2fc800cd7f7c94fc3b83118075a016c622f6
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Justin Charette <charetjc@gmail.com>
---
 pkgs/development/arduino/platformio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/arduino/platformio/default.nix b/pkgs/development/arduino/platformio/default.nix
index 248d07adf6e1..194385e79529 100644
--- a/pkgs/development/arduino/platformio/default.nix
+++ b/pkgs/development/arduino/platformio/default.nix
@@ -4,14 +4,14 @@
 let
   callPackage = newScope self;
 
-  version = "5.0.3";
+  version = "5.0.4";
 
   # pypi tarballs don't contain tests - https://github.com/platformio/platformio-core/issues/1964
   src = fetchFromGitHub {
     owner = "platformio";
     repo = "platformio-core";
     rev = "v${version}";
-    sha256 = "0sf5dy0cmhy66rmk0hq1by7nrmf7qz0a99hrk55dpbp6r6vnk3hw";
+    sha256 = "15jnhlhkk9z6cyzxw065r3080dqan951klwf65p152vfzg79wf84";
   };
 
   self = {
