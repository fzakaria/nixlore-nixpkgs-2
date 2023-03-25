From: "Matthieu Coudron" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/editors/vim/plugins/get-plugins.nix
Date: Sat, 25 Mar 2023 23:57:59 +0000
Message-ID: <223164.patch.15b6c8bfc0fe@nixpkgs.nixlore.dev>
In-Reply-To: <223164@nixpkgs.nixlore.dev>
References: <223164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223164/commits/15b6c8bfc0fed66b0c008e80f4e6940b714c7912
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/editors/vim/plugins/get-plugins.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/get-plugins.nix b/pkgs/applications/editors/vim/plugins/get-plugins.nix
index 1a6786031804..0aaec333c2d7 100644
--- a/pkgs/applications/editors/vim/plugins/get-plugins.nix
+++ b/pkgs/applications/editors/vim/plugins/get-plugins.nix
@@ -7,7 +7,6 @@ let
     inherit buildNeovimPluginFrom2Nix buildVimPluginFrom2Nix;
   } {} {};
   hasChecksum = value:
-    # true;
     lib.isAttrs value && lib.hasAttrByPath ["src" "outputHash"] value;
   getChecksum = name: value:
     if hasChecksum value then {
