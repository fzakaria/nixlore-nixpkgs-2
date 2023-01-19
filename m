From: "yater" <vater@bsd.services>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] there is no such an option
Date: Thu, 19 Jan 2023 07:41:22 +0000
Message-ID: <211538.patch.42940c32935d@nixpkgs.nixlore.dev>
In-Reply-To: <211538@nixpkgs.nixlore.dev>
References: <211538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211538/commits/42940c32935dad86481235f8513f3776463d36da
X-GitHub-Login: yater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is no services.nextcloud.nginx.enableImagemagick option.
---
 nixos/modules/services/web-apps/nextcloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index da621573f2a2..aa964d0a8b61 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -79,7 +79,7 @@ in {
       (which can be openend e.g. by running `nixos-help`).
     '')
     (mkRemovedOptionModule [ "services" "nextcloud" "disableImagemagick" ] ''
-      Use services.nextcloud.nginx.enableImagemagick instead.
+      Use services.nextcloud.enableImagemagick instead.
     '')
   ];
 
