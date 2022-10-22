From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/changedetection-io: fix typos
Date: Sat, 22 Oct 2022 00:36:42 +0000
Message-ID: <197144.patch.30df44aac2a4@nixpkgs.nixlore.dev>
In-Reply-To: <197144@nixpkgs.nixlore.dev>
References: <197144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197144/commits/30df44aac2a41f07848e6cbb78baccd190f558b9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/changedetection-io.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/changedetection-io.nix b/nixos/modules/services/web-apps/changedetection-io.nix
index f6452001a6a2..6a54311e35ed 100644
--- a/nixos/modules/services/web-apps/changedetection-io.nix
+++ b/nixos/modules/services/web-apps/changedetection-io.nix
@@ -119,7 +119,7 @@ in
     assertions = [
       {
         assertion = !((cfg.webDriverSupport == true) && (cfg.playwrightSupport == true));
-        message = "'services.changedetection-io.webDriverSupport' and 'services.changedetion-io.playwrightSupport' cannot be used together.";
+        message = "'services.changedetection-io.webDriverSupport' and 'services.changedetection-io.playwrightSupport' cannot be used together.";
       }
     ];
 
@@ -135,7 +135,7 @@ in
         serviceConfig = {
           User = cfg.user;
           Group = cfg.group;
-          StateDirectory = mkIf defaultStateDir "changedetion-io";
+          StateDirectory = mkIf defaultStateDir "changedetection-io";
           StateDirectoryMode = mkIf defaultStateDir "0750";
           WorkingDirectory = cfg.datastorePath;
           Environment = lib.optional (cfg.baseURL != null) "BASE_URL=${cfg.baseURL}"
