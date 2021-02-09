From: "Emmanouil Kampitakis" <madonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add example for restic rest server extra flags
Date: Tue, 09 Feb 2021 23:46:12 +0000
Message-ID: <112597.patch.5b85ab27b6a2@nixpkgs.nixlore.dev>
In-Reply-To: <112597@nixpkgs.nixlore.dev>
References: <112597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112597/commits/5b85ab27b6a24c2141b0b991b2b8a11ebb2ae2ed
X-GitHub-Login: madonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic-rest-server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/backup/restic-rest-server.nix b/nixos/modules/services/backup/restic-rest-server.nix
index d1b775f150dc..b071446e837a 100644
--- a/nixos/modules/services/backup/restic-rest-server.nix
+++ b/nixos/modules/services/backup/restic-rest-server.nix
@@ -51,6 +51,7 @@ in
 
     extraFlags = mkOption {
       type = types.listOf types.str;
+      example = [ "--max-size" "100000000" ];
       default = [];
       description = ''
         Extra commandline options to pass to Restic REST server.
