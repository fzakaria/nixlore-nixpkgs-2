From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] nextcloud23: 23.0.8 -> 23.0.9
Date: Sun, 25 Sep 2022 19:37:58 +0000
Message-ID: <192934.patch.0773518f95e9@nixpkgs.nixlore.dev>
In-Reply-To: <192934@nixpkgs.nixlore.dev>
References: <192934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192934/commits/0773518f95e9d451137e85a128e92e9553ddbfb2
X-GitHub-Login: Weathercold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://nextcloud.com/changelog/#23-0-9
(cherry picked from commit 0e3e28fef01b076f0206036b65962abac842515d)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index bf3e80d09303..894f5e703756 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -46,8 +46,8 @@ in {
   '';
 
   nextcloud23 = generic {
-    version = "23.0.8";
-    sha256 = "ac3d042253399be25a2aa01c799dec75a1459b6ae453874414f6528cc2ee5061";
+    version = "23.0.9";
+    sha256 = "sha256-Ysxapp8IpRcRBC3CRM4yxoGYCuedAVURT3FhDD4jNBY=";
   };
 
   nextcloud24 = generic {
