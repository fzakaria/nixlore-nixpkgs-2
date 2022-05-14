From: "Vanilla" <osu_Vanilla@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.piousdeer.adwaita-theme: init at 1.0.5.
Date: Sat, 14 May 2022 04:33:52 +0000
Message-ID: <172977.patch.b883f26ae939@nixpkgs.nixlore.dev>
In-Reply-To: <172977@nixpkgs.nixlore.dev>
References: <172977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172977/commits/b883f26ae939a4921874b4e2fd9cee631415c3ff
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix        | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index db018bfb67ef..9000e81eccdc 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1650,6 +1650,22 @@ let
         };
       };
 
+      piousdeer.adwaita-theme = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "adwaita-theme";
+          publisher = "piousdeer";
+          version = "1.0.5";
+          sha256 = "";
+        };
+        meta = with lib; {
+          description = "VS Code theme for the GNOME desktop";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=piousdeer.adwaita-theme";
+          homepage = "https://github.com/piousdeer/vscode-adwaita";
+          license = licenses.gpl3;
+          maintainers = with maintainers; [ vanilla ];
+        };
+      };
+
       redhat.java = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "java";
