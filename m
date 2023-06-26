From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update nixos/modules/services/misc/transfer-sh.nix
Date: Mon, 26 Jun 2023 12:13:49 +0000
Message-ID: <239916.patch.19f60c1f9841@nixpkgs.nixlore.dev>
In-Reply-To: <239916@nixpkgs.nixlore.dev>
References: <239916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239916/commits/19f60c1f98418972bb9e197b802e44fe606b9f9a
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nuko <host@nuko.city>
---
 nixos/modules/services/misc/transfer-sh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/transfer-sh.nix b/nixos/modules/services/misc/transfer-sh.nix
index 1a220798124e..b714bf2c34f2 100644
--- a/nixos/modules/services/misc/transfer-sh.nix
+++ b/nixos/modules/services/misc/transfer-sh.nix
@@ -14,7 +14,7 @@ in
       environmentFile = mkOption {
         type = types.nullOr types.path;
         default = null;
-        description = lib.mdDoc "Environment file as defined in {manpage}`systemd.exec(5)`.";
+        description = "Environment file as defined in {manpage}`systemd.exec(5)`.";
       };
 
       user = mkOption {
