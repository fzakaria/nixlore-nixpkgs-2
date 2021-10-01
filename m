From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] shorter
Date: Fri, 01 Oct 2021 14:04:42 +0000
Message-ID: <140153.patch.431ff2cdcd54@nixpkgs.nixlore.dev>
In-Reply-To: <140153@nixpkgs.nixlore.dev>
References: <140153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140153/commits/431ff2cdcd5482ede273f3cccbff10a5645ba721
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index bf4d69ced53d..05e677219163 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -37,7 +37,7 @@ in
       default = true;
       description = ''
         Whether to add the FQDN and hostname entries to /etc/hosts,
-        mapping FQDN and hostname to 127.0.0.2 and optionally ::1 if
+        mapping them to 127.0.0.2 and optionally ::1 if
         IPv6 is enabled.
 
         Setting this to false prevents DNS entries from being
