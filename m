From: "Max Fan" <root@max.fan>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Replace link to 3rd party docs
Date: Tue, 03 Jan 2023 04:18:21 +0000
Message-ID: <208841.patch.40faf5484639@nixpkgs.nixlore.dev>
In-Reply-To: <208841@nixpkgs.nixlore.dev>
References: <208841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208841/commits/40faf5484639d037babe1bfb9b0504ed70b01573
X-GitHub-Login: InnovativeInventor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: pennae <82953136+pennae@users.noreply.github.com>
---
 nixos/modules/services/backup/borgmatic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
index 9f670237160a..95e06985dc37 100644
--- a/nixos/modules/services/backup/borgmatic.nix
+++ b/nixos/modules/services/backup/borgmatic.nix
@@ -15,7 +15,7 @@ in {
       type = types.str;
       description = lib.mdDoc ''
         Frequency at which borgmatic should be run. See
-        https://man7.org/linux/man-pages/man7/systemd.time.7.html for
+        {manpage}`systemd.time(7)` for
         options.
       '';
     };
