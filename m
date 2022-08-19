From: "Jo-Blade" <59778661+Jo-Blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update mautrix-whatsapp.nix
Date: Fri, 19 Aug 2022 09:27:51 +0000
Message-ID: <187416.patch.585bc4a4b3db@nixpkgs.nixlore.dev>
In-Reply-To: <187416@nixpkgs.nixlore.dev>
References: <187416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187416/commits/585bc4a4b3db377b0adf11a9f8d687c594479d74
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove trailing-whitespaces
---
 nixos/modules/services/matrix/mautrix-whatsapp.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
index 7dafc1c44ee5..08b48c2dd649 100644
--- a/nixos/modules/services/matrix/mautrix-whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix-whatsapp.nix
@@ -47,13 +47,13 @@ in {
         example = literalExpression ''
           {
             homeserver.domain = "mydomain";
-      
+
             bridge = {
               permissions = {
                 "mydomain.example" = "user";
                 "@admin:mydomain.example" = "admin";
               };
-      
+
               encryption = {
                 allow = true;
                 default = true;
