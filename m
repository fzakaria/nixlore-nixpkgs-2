From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/28] nixos/thefuck: fix typo
Date: Mon, 25 Jan 2021 12:11:19 +0000
Message-ID: <110762.patch.8004c4f8b97c@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/8004c4f8b97c8fc202704b704a354765888d1f66
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Manuel Mendez <708570+mmlb@users.noreply.github.com>
---
 nixos/modules/programs/thefuck.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/thefuck.nix b/nixos/modules/programs/thefuck.nix
index 18602f5caed0..e10acc35619d 100644
--- a/nixos/modules/programs/thefuck.nix
+++ b/nixos/modules/programs/thefuck.nix
@@ -27,7 +27,7 @@ in
             The default value is `fuck`, but you can use anything else as well.
           '';
         };
-        recursive = mkEnableOption "recursively applying rules untilthe command runs";
+        recursive = mkEnableOption "recursively applying rules until the command runs";
         noConfirm = mkEnableOption "applying rules automatically, without any user confirmation";
         instantMode = mkEnableOption ''
           the experimental instant mode, that reduces evaluation times by logging shell output
