From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Apply suggestions from code review
Date: Sun, 24 Oct 2021 20:08:19 +0000
Message-ID: <142778.patch.18f515bee79e@nixpkgs.nixlore.dev>
In-Reply-To: <142778@nixpkgs.nixlore.dev>
References: <142778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142778/commits/18f515bee79e3145f75b8a8831e3ce674dad93ad
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: markuskowa <markus.kowalewski@gmail.com>
---
 nixos/modules/system/boot/binfmt.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
index fe6a4e071605..fdb4d0e4c7fb 100644
--- a/nixos/modules/system/boot/binfmt.nix
+++ b/nixos/modules/system/boot/binfmt.nix
@@ -249,7 +249,6 @@ in {
           List of systems to emulate. Will also configure Nix to
           support your new systems.
           Warning: the builder can execute all emulated systems within the same build, which introduces impurities in the case of cross compilation.
-          In case of cross compilation this introduces impurity.
         '';
         type = types.listOf types.str;
       };
