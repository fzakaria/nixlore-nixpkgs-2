From: "Sivizius" <sivizius@sivizius.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos//cri-o: fixed defaultText of package-option.
Date: Sat, 16 Jul 2022 12:02:04 +0000
Message-ID: <181722.patch.01debca3ada0@nixpkgs.nixlore.dev>
In-Reply-To: <181722@nixpkgs.nixlore.dev>
References: <181722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181722/commits/01debca3ada0a0031ef464ff9ae1acc4a22b080d
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

undefined variable 'opt', replaced with full option.
---
 nixos/modules/virtualisation/cri-o.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/cri-o.nix b/nixos/modules/virtualisation/cri-o.nix
index cf5110001503..b5d6c8102268 100644
--- a/nixos/modules/virtualisation/cri-o.nix
+++ b/nixos/modules/virtualisation/cri-o.nix
@@ -73,7 +73,7 @@ in
       default = crioPackage;
       defaultText = literalDocBook ''
         <literal>pkgs.cri-o</literal> built with
-        <literal>config.${opt.extraPackages}</literal>.
+        <literal>config.virtualisation.cri-o.extraPackages</literal>.
       '';
       internal = true;
       description = ''
