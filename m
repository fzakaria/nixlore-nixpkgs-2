From: "Tim Van Baak" <tim.vanbaak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] nixos/nebula: Remove unnecessary package from service user
Date: Mon, 01 Feb 2021 02:49:14 +0000
Message-ID: <111518.patch.511465ade01d@nixpkgs.nixlore.dev>
In-Reply-To: <111518@nixpkgs.nixlore.dev>
References: <111518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518/commits/511465ade01d1a677d2ddc32b2fa62d1bc651271
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nebula.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index 31c3da024372..b936b2a1cf38 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -211,7 +211,6 @@ in
           group = nameToId netName;
           description = "Nebula service user for network ${netName}";
           isSystemUser = true;
-          packages = [ netCfg.package ];
         };
       }) cfg.networks);
 
