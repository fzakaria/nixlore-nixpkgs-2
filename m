From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/sanoid: format with nixfmt
Date: Thu, 08 Jun 2023 19:43:48 +0000
Message-ID: <236729.patch.918cce517942@nixpkgs.nixlore.dev>
In-Reply-To: <236729@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729/commits/918cce5179428cb169de46be2f1095f6069bc6fb
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sanoid.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/sanoid.nix b/nixos/tests/sanoid.nix
index 2d0528449257..50fa44623cc9 100644
--- a/nixos/tests/sanoid.nix
+++ b/nixos/tests/sanoid.nix
@@ -57,12 +57,18 @@ in
             "pool/sanoid1" = {
               source = "pool/sanoid";
               target = "root@target:pool/sanoid1";
-              extraArgs = [ "--no-sync-snap" "--create-bookmark" ];
+              extraArgs = [
+                "--no-sync-snap"
+                "--create-bookmark"
+              ];
             };
             "pool/sanoid2" = {
               source = "pool/sanoid";
               target = "root@target:pool/sanoid2";
-              extraArgs = [ "--no-sync-snap" "--create-bookmark" ];
+              extraArgs = [
+                "--no-sync-snap"
+                "--create-bookmark"
+              ];
             };
 
             # Test pool without parent (regression test for https://github.com/NixOS/nixpkgs/pull/180111)
