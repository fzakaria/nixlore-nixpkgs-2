From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] nixos/tests: remove data_dir argument from test
Date: Mon, 18 Jan 2021 13:42:44 +0000
Message-ID: <109761.patch.0c52d114d9e9@nixpkgs.nixlore.dev>
In-Reply-To: <109761@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761/commits/0c52d114d9e97281c324f3e77b47a6bc6b0aeee4
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nomad.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/nomad.nix b/nixos/tests/nomad.nix
index d6460efa8901..bd052152bd65 100644
--- a/nixos/tests/nomad.nix
+++ b/nixos/tests/nomad.nix
@@ -20,8 +20,6 @@ import ./make-test-python.nix (
           enable = true;
 
           settings = {
-            data_dir = "/var/lib/nomad";
-
             server = {
               enabled = true;
               bootstrap_expect = 1;
