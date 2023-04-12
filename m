From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/keter: fix port type
Date: Wed, 12 Apr 2023 10:25:37 +0000
Message-ID: <225877.patch.45539f85522d@nixpkgs.nixlore.dev>
In-Reply-To: <225877@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877/commits/45539f85522de01b3595ed307db782df29f91461
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/keter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
index bce2e8372b78..3916c486475d 100644
--- a/nixos/modules/services/web-servers/keter/default.nix
+++ b/nixos/modules/services/web-servers/keter/default.nix
@@ -51,7 +51,7 @@ Keep an old app running and swap the ports when the new one is booted.
                   description = lib.mdDoc "host";
                 };
                 port = lib.mkOption {
-                  type = lib.types.int;
+                  type = lib.types.port;
                   description = lib.mdDoc "port";
                 };
               };
