From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/borgbackup: Fix documentation formatting
Date: Wed, 30 Sep 2020 20:15:46 +0000
Message-ID: <99196.patch.05dd97ddf6c3@nixpkgs.nixlore.dev>
In-Reply-To: <99196@nixpkgs.nixlore.dev>
References: <99196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99196/commits/05dd97ddf6c3aad3ad57993e77a0e0ec2795e255
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <nix@dotlambda.de>
---
 nixos/modules/services/backup/borgbackup.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 76416ba35d93..bf7e04a1cfe7 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -359,7 +359,8 @@ in {
               (in seconds) or a time span value, e.g.,
               <literal>"5min 20s"</literal>.
               If you do not want a failed backup to restart automatically, use
-              <literal>null</literal>.  '';
+              <literal>null</literal>.
+            '';
             example = "10 min";
           };
 
