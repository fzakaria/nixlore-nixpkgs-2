From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.lxd: increase diskSize to 4096
Date: Sun, 23 Oct 2022 04:25:44 +0000
Message-ID: <197321.patch.c2c6c8a108f1@nixpkgs.nixlore.dev>
In-Reply-To: <197321@nixpkgs.nixlore.dev>
References: <197321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197321/commits/c2c6c8a108f13d3b86963dcf712e02250add1470
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lxd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/lxd.nix b/nixos/tests/lxd.nix
index 3894e09859b6..2c2c19e0eecf 100644
--- a/nixos/tests/lxd.nix
+++ b/nixos/tests/lxd.nix
@@ -23,7 +23,7 @@ in {
 
   nodes.machine = { lib, ... }: {
     virtualisation = {
-      diskSize = 2048;
+      diskSize = 4096;
 
       # Since we're testing `limits.cpu`, we've gotta have a known number of
       # cores to lean on
