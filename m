From: "Jo-Blade" <59778661+Jo-Blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update mautrix-whatsapp.nix
Date: Fri, 19 Aug 2022 09:27:48 +0000
Message-ID: <187416.patch.fe3039d649ac@nixpkgs.nixlore.dev>
In-Reply-To: <187416@nixpkgs.nixlore.dev>
References: <187416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187416/commits/fe3039d649acd24384482fedc5abd990894e870e
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove tabs
---
 nixos/modules/services/matrix/mautrix-whatsapp.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
index cb6b57b52571..fa553e8e0f8b 100644
--- a/nixos/modules/services/matrix/mautrix-whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix-whatsapp.nix
@@ -69,8 +69,8 @@ in {
           Configuration options should match those described in
           [example-config.yaml](https://github.com/mautrix/whatsapp/blob/master/example-config.yaml).
 
-          Secret tokens should not be specified or only in the registration file
-	  Database password should be specified only in /var/lib/mautrix-whatsapp/db-password
+          Secret tokens should not be specified or only in the registration file.
+          Database password should be specified only in /var/lib/mautrix-whatsapp/db-password
         '';
       };
 
