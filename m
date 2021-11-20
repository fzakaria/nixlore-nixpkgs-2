From: "duck" <me@duck.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/znapzend: literalExpression replaces literalExample
Date: Sat, 20 Nov 2021 06:50:36 +0000
Message-ID: <146732.patch.2ebae561adc9@nixpkgs.nixlore.dev>
In-Reply-To: <146732@nixpkgs.nixlore.dev>
References: <146732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146732/commits/2ebae561adc9e7a2922aafdab7305640d23c27c5
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/znapzend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
index 3b90a4a153f2..2253c11e1b88 100644
--- a/nixos/modules/services/backup/znapzend.nix
+++ b/nixos/modules/services/backup/znapzend.nix
@@ -306,7 +306,7 @@ in
         type = types.listOf types.str;
         default = [];
         description = "Extra flags passed to the znapzend daemon.";
-        example = literalExample ''[ "--rootexec=sudo" ]'';
+        example = literalExpression ''[ "--rootexec=sudo" ]'';
       };
 
       features.oracleMode = mkEnableOption ''
