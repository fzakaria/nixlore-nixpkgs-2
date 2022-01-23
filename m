From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/noto-fonts: add midchildan as maintainer
Date: Sun, 23 Jan 2022 16:21:49 +0000
Message-ID: <156342.patch.233931b7a350@nixpkgs.nixlore.dev>
In-Reply-To: <156342@nixpkgs.nixlore.dev>
References: <156342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156342/commits/233931b7a3507da66e94bf8d3a6f83eb56b0bd0b
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/noto-fonts.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/noto-fonts.nix b/nixos/tests/noto-fonts.nix
index 829d7797d012..049dc766bd3b 100644
--- a/nixos/tests/noto-fonts.nix
+++ b/nixos/tests/noto-fonts.nix
@@ -1,7 +1,7 @@
 import ./make-test-python.nix ({ pkgs, lib, ... }: {
   name = "noto-fonts";
   meta = {
-    maintainers = with lib.maintainers; [ nickcao ];
+    maintainers = with lib.maintainers; [ nickcao midchildan ];
   };
 
   machine = {
