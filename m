From: "Milan Svoboda" <milan.svoboda@centrum.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/modules/tasks/auto-upgrade.nix
Date: Mon, 28 Dec 2020 15:33:44 +0000
Message-ID: <107805.patch.79ffa884209b@nixpkgs.nixlore.dev>
In-Reply-To: <107805@nixpkgs.nixlore.dev>
References: <107805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107805/commits/79ffa884209b30963a24ae9d90c3179dfea4af2a
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Louis Bettens <lourkeur@users.noreply.github.com>
---
 nixos/modules/tasks/auto-upgrade.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index a4fb57335a33..55cb3f115873 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -68,7 +68,7 @@ in {
         example = "04:40";
         description = ''
           How often or when upgrade occurs. For most desktop and server systems
-          a sufficient trimming frequency is once a day.
+          a sufficient upgrade frequency is once a day.
 
           The format is described in
           <citerefentry><refentrytitle>systemd.time</refentrytitle>
