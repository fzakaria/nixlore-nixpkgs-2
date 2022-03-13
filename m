From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] nixos: systemd-user: make additionalUpstreamUserUnits internal
Date: Sun, 13 Mar 2022 16:07:43 +0000
Message-ID: <164016.patch.6514bb46201f@nixpkgs.nixlore.dev>
In-Reply-To: <164016@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016/commits/6514bb46201fca7ea0a35828c98f711d952be878
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/user.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
index 3e099ba30f2c..966b8ce3f816 100644
--- a/nixos/modules/system/boot/systemd/user.nix
+++ b/nixos/modules/system/boot/systemd/user.nix
@@ -109,6 +109,7 @@ in {
       description = ''
         Additional units shipped with systemd that shall be enabled for per-user systemd instances.
       '';
+      internal = true;
     };
   };
 
