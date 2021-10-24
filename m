From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update nixos/modules/system/boot/binfmt.nix
Date: Sun, 24 Oct 2021 20:08:17 +0000
Message-ID: <142778.patch.e15201129b0d@nixpkgs.nixlore.dev>
In-Reply-To: <142778@nixpkgs.nixlore.dev>
References: <142778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142778/commits/e15201129b0d99f1df795c777424fb781b270c14
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Moritz Hedtke <13287984+mohe2015@users.noreply.github.com>
---
 nixos/modules/system/boot/binfmt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
index 91d22f217feb..a846456c36d6 100644
--- a/nixos/modules/system/boot/binfmt.nix
+++ b/nixos/modules/system/boot/binfmt.nix
@@ -248,7 +248,7 @@ in {
         description = ''
           List of systems to emulate. Will also configure Nix to
           support your new systems.
-          Be careful nix build can execute all emulated systems at the same time.
+          Be careful as a build can execute all emulated systems at the same time.
           In case of cross compilation this introduces impurity.
         '';
         type = types.listOf types.str;
