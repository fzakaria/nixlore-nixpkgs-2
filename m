From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/60] nixos/keter: fix port type
Date: Fri, 23 Jun 2023 03:15:55 +0000
Message-ID: <239281.patch.855b44d84e02@nixpkgs.nixlore.dev>
In-Reply-To: <239281@nixpkgs.nixlore.dev>
References: <239281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239281/commits/855b44d84e0223a52077ca3c3d045a424df21d4a
X-GitHub-Login: purepani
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
