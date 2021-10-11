From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/git: use attrsRec
Date: Mon, 11 Oct 2021 16:51:08 +0000
Message-ID: <141274.patch.ad511e8a2cd8@nixpkgs.nixlore.dev>
In-Reply-To: <141274@nixpkgs.nixlore.dev>
References: <141274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141274/commits/ad511e8a2cd82fba0267459aa44a0b706e0fe87d
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/git.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
index 6c60daf21f9f..58c05879bea8 100644
--- a/nixos/modules/programs/git.nix
+++ b/nixos/modules/programs/git.nix
@@ -20,7 +20,7 @@ in
       };
 
       config = mkOption {
-        type = types.attrs;
+        type = types.attrsRec;
         default = { };
         example = {
           init.defaultBranch = "main";
