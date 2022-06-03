From: "Victor SENE" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update nixos/modules/services/misc/mautrix-whatsapp.nix
Date: Fri, 03 Jun 2022 00:37:19 +0000
Message-ID: <176025.patch.248fef9e8cb0@nixpkgs.nixlore.dev>
In-Reply-To: <176025@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025/commits/248fef9e8cb043e0853d66dc1e06353de5ecebf1
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Luflosi <Luflosi@users.noreply.github.com>
---
 nixos/modules/services/misc/mautrix-whatsapp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
index 75f9aea5bd59..23550c1650be 100644
--- a/nixos/modules/services/misc/mautrix-whatsapp.nix
+++ b/nixos/modules/services/misc/mautrix-whatsapp.nix
@@ -39,7 +39,7 @@ in
           domain = config.services.matrix-synapse.settings.server_name;
         };
         appservice = rec {
-          address = http://localhost:29318;
+          address = "http://localhost:29318";
           hostname = "0.0.0.0";
           port = 29318;
           database = {
