From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update nixos/modules/config/networking.nix
Date: Fri, 01 Oct 2021 14:04:39 +0000
Message-ID: <140153.patch.8a54218ced3e@nixpkgs.nixlore.dev>
In-Reply-To: <140153@nixpkgs.nixlore.dev>
References: <140153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140153/commits/8a54218ced3ef4da3dd72e186e5f57e6c807f425
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Graham Christensen <graham@grahamc.com>
---
 nixos/modules/config/networking.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index d0d7e3da2202..5ad4c1ca3f9f 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -32,7 +32,7 @@ in
       '';
     };
 
-    networking.addFQDNAndHostnameEntries = lib.mkOption {
+    networking.includeFQDNAndHostnameEntries = lib.mkOption {
       type = types.bool;
       default = true;
       description = ''
