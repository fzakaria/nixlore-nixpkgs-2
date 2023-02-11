From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] proxmox-backup-client: add christoph-heiss as maintainer
Date: Sat, 11 Feb 2023 11:56:25 +0000
Message-ID: <215812.patch.b1f77073bc7b@nixpkgs.nixlore.dev>
In-Reply-To: <215812@nixpkgs.nixlore.dev>
References: <215812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215812/commits/b1f77073bc7befc680055095bd13a1e97530e265
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/applications/backup/proxmox-backup-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/backup/proxmox-backup-client/default.nix b/pkgs/applications/backup/proxmox-backup-client/default.nix
index 7c6cf6408a51..92e44fc90feb 100644
--- a/pkgs/applications/backup/proxmox-backup-client/default.nix
+++ b/pkgs/applications/backup/proxmox-backup-client/default.nix
@@ -64,7 +64,7 @@ rustPlatform.buildRustPackage rec {
     description = "The command line client for Proxmox Backup Server";
     homepage = "https://pbs.proxmox.com/docs/backup-client.html";
     license = licenses.agpl3Only;
-    maintainers = with maintainers; [ cofob ];
+    maintainers = with maintainers; [ cofob christoph-heiss ];
     platforms = platforms.linux;
   };
 }
