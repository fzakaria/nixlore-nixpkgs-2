From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vdirsyncer: fix description
Date: Fri, 28 Oct 2022 10:03:59 +0000
Message-ID: <198247.patch.94d24f136e53@nixpkgs.nixlore.dev>
In-Reply-To: <198247@nixpkgs.nixlore.dev>
References: <198247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198247/commits/94d24f136e532669c6074ff7ac1238b59e102586
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/vdirsyncer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/vdirsyncer.nix b/nixos/modules/services/networking/vdirsyncer.nix
index c818b640a41d..6a069943434d 100644
--- a/nixos/modules/services/networking/vdirsyncer.nix
+++ b/nixos/modules/services/networking/vdirsyncer.nix
@@ -106,7 +106,7 @@ in
             forceDiscover = mkOption {
               type = types.bool;
               default = false;
-              description = literalMD ''
+              description = mdDoc ''
                 Run `yes | vdirsyncer discover` prior to `vdirsyncer sync`
               '';
             };
