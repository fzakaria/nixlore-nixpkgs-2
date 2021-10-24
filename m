From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Update nixos/modules/system/boot/binfmt.nix
Date: Sun, 24 Oct 2021 20:08:15 +0000
Message-ID: <142778.patch.44fd2033ea5a@nixpkgs.nixlore.dev>
In-Reply-To: <142778@nixpkgs.nixlore.dev>
References: <142778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142778/commits/44fd2033ea5ad04746c8ec4f12283c4ac5bf186d
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/system/boot/binfmt.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
index 7919374f93dd..8cbb30a6997c 100644
--- a/nixos/modules/system/boot/binfmt.nix
+++ b/nixos/modules/system/boot/binfmt.nix
@@ -248,8 +248,8 @@ in {
         description = ''
           List of systems to emulate. Will also configure Nix to
           support your new systems.
-          But be careful, Nix build can execute all emulated systems.
-          In case of cross compilation this option introduces impurity issues.
+          Be careful nix build can execute all emulated systems at the same time.
+          In case of cross compilation this can introduces impurity issues.
         '';
         type = types.listOf types.str;
       };
