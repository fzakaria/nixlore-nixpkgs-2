From: "1000101" <b1000101@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/blockbook-frontend: adjust tests to bitcoind
Date: Wed, 29 Jul 2020 11:01:17 +0000
Message-ID: <94167.patch.046a80f7a4fe@nixpkgs.nixlore.dev>
In-Reply-To: <94167@nixpkgs.nixlore.dev>
References: <94167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94167/commits/046a80f7a4fe22660b5ee4a02305cf2f5184f2da
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/blockbook-frontend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/blockbook-frontend.nix b/nixos/tests/blockbook-frontend.nix
index 67d0fcab9479..5fbfc6c30c1a 100644
--- a/nixos/tests/blockbook-frontend.nix
+++ b/nixos/tests/blockbook-frontend.nix
@@ -8,7 +8,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     services.blockbook-frontend."test" = {
       enable = true;
     };
-    services.bitcoind = {
+    services.bitcoind.mainnet = {
       enable = true;
       rpc = {
         port = 8030;
