From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] check-updates.nix: removed trailing whitespace
Date: Tue, 15 Jun 2021 20:03:28 +0000
Message-ID: <126987.patch.fa37916b0bc0@nixpkgs.nixlore.dev>
In-Reply-To: <126987@nixpkgs.nixlore.dev>
References: <126987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126987/commits/fa37916b0bc0c1a659ac0095aea2d13dce54f1fe
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/check-updates.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/check-updates.nix b/nixos/modules/services/system/check-updates.nix
index 88d0bd120e79..db5ff6c80fb5 100644
--- a/nixos/modules/services/system/check-updates.nix
+++ b/nixos/modules/services/system/check-updates.nix
@@ -83,7 +83,7 @@ in {
       script = ''
         current=$(cat /nix/var/nix/profiles/system/nixos-version | sed 's/.*\.\([0-9a-f]*\)$/\1/')
         length=$(echo -n $current | wc -c)
- 
+
         incoming=$(curl -N -L ${cfg.channel}/git-revision | cut -c 1-$length 2>&1)
         unset length
 
