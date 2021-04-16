From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/nextcloud: build manual without warnings
Date: Fri, 16 Apr 2021 15:54:15 +0000
Message-ID: <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
In-Reply-To: <119638@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638/commits/3498c5ff3c7e476298fa6730c90abec4871f0e9a
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index a5874a2bfb8b..62ae763b69bc 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -104,7 +104,7 @@ in {
         The appid must be identical to the "id" value in the apps appinfo/info.xml.
         Using this will disable the appstore to prevent Nextcloud from updating these apps (see <xref linkend="opt-services.nextcloud.appstoreEnable" />).
       '';
-      example = literalExample ''
+      example = literalExpression ''
         {
           maps = pkgs.fetchNextcloudApp {
             name = "maps";
