From: "Fritz Otlinghaus" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ihaskell: add type
Date: Sun, 31 Jan 2021 10:14:02 +0000
Message-ID: <111415.patch.66f61701402d@nixpkgs.nixlore.dev>
In-Reply-To: <111415@nixpkgs.nixlore.dev>
References: <111415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111415/commits/66f61701402dcf753a4ae8f5116da788e307cbb7
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ihaskell.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/ihaskell.nix b/nixos/modules/services/misc/ihaskell.nix
index 684a242d7385..78a01a8dbed3 100644
--- a/nixos/modules/services/misc/ihaskell.nix
+++ b/nixos/modules/services/misc/ihaskell.nix
@@ -22,6 +22,7 @@ in
 
       extraPackages = mkOption {
         default = self: [];
+        type = types.listOf types.package;
         example = literalExample ''
           haskellPackages: [
             haskellPackages.wreq
