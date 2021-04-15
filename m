From: "Jeff Mitchell" <jeffrey.mitchell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update protobuf to 3.15.8
Date: Thu, 15 Apr 2021 21:23:40 +0000
Message-ID: <119574.patch.cec8914f19ed@nixpkgs.nixlore.dev>
In-Reply-To: <119574@nixpkgs.nixlore.dev>
References: <119574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119574/commits/cec8914f19edfa746811ce45af0607343e323432
X-GitHub-Login: jefferai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/3.15.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/3.15.nix b/pkgs/development/libraries/protobuf/3.15.nix
index 661a552882e8..e4783be6a351 100644
--- a/pkgs/development/libraries/protobuf/3.15.nix
+++ b/pkgs/development/libraries/protobuf/3.15.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }:
 
 callPackage ./generic-v3.nix {
-  version = "3.15.7";
-  sha256 = "03fx96rwxfbmr47f1nrflvaq5kk5p3a9wms4688nbnmymyghyml0";
+  version = "3.15.8";
+  sha256 = "1q3k8axhq6g8fqczmd6kbgzpdplrrgygppym4x1l99lzhplx9rqv";
 }
