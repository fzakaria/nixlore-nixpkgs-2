From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] nixos: systemd-user: fix additionalUpstreamUserUnits description
Date: Sun, 13 Mar 2022 16:07:45 +0000
Message-ID: <164016.patch.397b8257a0f9@nixpkgs.nixlore.dev>
In-Reply-To: <164016@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016/commits/397b8257a0f926c518a01dd20d2911945a649743
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 nixos/modules/system/boot/systemd/user.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
index 966b8ce3f816..e30f83f3457f 100644
--- a/nixos/modules/system/boot/systemd/user.nix
+++ b/nixos/modules/system/boot/systemd/user.nix
@@ -107,7 +107,7 @@ in {
       type = types.listOf types.str;
       example = [];
       description = ''
-        Additional units shipped with systemd that shall be enabled for per-user systemd instances.
+        Additional units shipped with systemd that should be enabled for per-user systemd instances.
       '';
       internal = true;
     };
