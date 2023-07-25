From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncoid: set PrivateUsers=false for zfs 2.2.0
Date: Tue, 25 Jul 2023 07:34:20 +0000
Message-ID: <245333.patch.598535909ed9@nixpkgs.nixlore.dev>
In-Reply-To: <245333@nixpkgs.nixlore.dev>
References: <245333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245333/commits/598535909ed9086cf7fcfed11c49959389112369
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/syncoid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
index 0f375455e7ed..21cc3e197365 100644
--- a/nixos/modules/services/backup/syncoid.nix
+++ b/nixos/modules/services/backup/syncoid.nix
@@ -369,7 +369,7 @@ in
               PrivateDevices = true;
               PrivateMounts = true;
               PrivateNetwork = mkDefault false;
-              PrivateUsers = true;
+              PrivateUsers = mkDefault false;
               ProtectClock = true;
               ProtectControlGroups = true;
               ProtectHome = true;
