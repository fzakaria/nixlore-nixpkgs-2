From: "Victor SENE" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Update nixos/modules/services/misc/mautrix-whatsapp.nix
Date: Fri, 03 Jun 2022 00:37:18 +0000
Message-ID: <176025.patch.436779aeae9b@nixpkgs.nixlore.dev>
In-Reply-To: <176025@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025/commits/436779aeae9bbad72299dab72df612c3090ed0a2
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Luflosi <Luflosi@users.noreply.github.com>
---
 nixos/modules/services/misc/mautrix-whatsapp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
index 655313eb2b05..75f9aea5bd59 100644
--- a/nixos/modules/services/misc/mautrix-whatsapp.nix
+++ b/nixos/modules/services/misc/mautrix-whatsapp.nix
@@ -129,7 +129,7 @@ in
     users.users.mautrix-whatsapp = {
       isSystemUser = true;
       group = "mautrix-whatsapp";
-      home = ${dataDir};
+      home = dataDir;
     };
     services.matrix-synapse.settings.app_service_config_files = [ "${registrationFile}" ];
 
