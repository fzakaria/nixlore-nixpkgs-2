From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/31] Use <literal></literal> instead of backticks
Date: Tue, 07 Dec 2021 04:25:10 +0000
Message-ID: <149241.patch.fa9cb78d5b57@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241/commits/fa9cb78d5b57ed8da30d4a6303761a344c152073
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 4e7b09fd5ed2..bbabd5d7bd22 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -746,7 +746,7 @@ in
                 default = false;
                 type = types.bool;
                 description = ''
-                  For use with the `passwordLess` option if your device requires a pin.
+                  For use with the <literal>passwordLess</literal> option if your device requires a pin.
 
                   Enable only when your device is PIN protected, such as is configurable with <link xlink:href="https://www.yubico.com/">Yubikey</link>.
                 '';
