From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/generic-extlinux-compatible: fix docbook syntax
Date: Tue, 23 Jun 2020 19:10:24 +0000
Message-ID: <91371.patch.c07a6f874333@nixpkgs.nixlore.dev>
In-Reply-To: <91371@nixpkgs.nixlore.dev>
References: <91371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91371/commits/c07a6f8743334fe92f6f7edbb2531e44e2032a48
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/loader/generic-extlinux-compatible/default.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
index 416f8aeb1d38..bd508bbe8eaa 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
@@ -44,7 +44,7 @@ in
         readOnly = true;
         description = ''
           Contains the builder command used to populate an image,
-          honoring all options except the -c <path-to-default-configuration>
+          honoring all options except the <literal>-c &lt;path-to-default-configuration&gt;</literal>
           argument.
           Useful to have for sdImage.populateRootCommands
         '';
