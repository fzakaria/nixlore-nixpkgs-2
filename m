From: "Milo Gertjejansen" <milo@milogert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update common.nix
Date: Thu, 11 May 2023 16:09:30 +0000
Message-ID: <231313.patch.fffb36361f5c@nixpkgs.nixlore.dev>
In-Reply-To: <231313@nixpkgs.nixlore.dev>
References: <231313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231313/commits/fffb36361f5c80554ec01c17bd48ae09211634fa
X-GitHub-Login: milogert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/beekeeper-studio/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/database/beekeeper-studio/common.nix b/pkgs/development/tools/database/beekeeper-studio/common.nix
index 8fa3bcaa318f..050f8a0c8d0c 100644
--- a/pkgs/development/tools/database/beekeeper-studio/common.nix
+++ b/pkgs/development/tools/database/beekeeper-studio/common.nix
@@ -15,7 +15,7 @@ in
 appimageTools.wrapType2 {
   inherit name src;
 
-  multiPkgs = null; # no 32bit needed
+  multiArch = false; # no 32bit needed
   extraPkgs = pkgs: appimageTools.defaultFhsEnvArgs.multiPkgs pkgs ++ [ pkgs.bash ];
 
   extraInstallCommands = ''
