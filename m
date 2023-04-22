From: "jackyliu16" <18922251299@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] vscode-extension.dictionary: init at 0.0.2
Date: Sat, 22 Apr 2023 10:20:48 +0000
Message-ID: <227581.patch.6259dbc3634b@nixpkgs.nixlore.dev>
In-Reply-To: <227581@nixpkgs.nixlore.dev>
References: <227581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227581/commits/6259dbc3634b60049dfabbf33584c06ba0d357e5
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix      | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index e67ad34dc996..3729b6e60a6d 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -690,7 +690,7 @@ let
           maintainers = with lib.maintainers; [ onedragon ];
         };
       };
-      
+
       colejcummins.llvm-syntax-highlighting = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "llvm-syntax-highlighting";
@@ -1159,6 +1159,22 @@ let
         };
       };
 
+      ExiaHuang.dictionary = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          publisher = "ExiaHuang";
+          name = "dictionary";
+          version = "0.0.2";
+          sha256 = "sha256-caNcbDTB/F2mdlGpfIfJv13lzY5Wwj7p7r8dAte9+3A=";
+        };
+        meta = {
+          description   = "汉英英汉词典, 金山词霸, 有道翻译 for vscode";
+          repositories  = "https://github.com/exiahuang/fanyi-vscode.git";
+          homepage      = "https://github.com/exiahuang/fanyi-vscode";
+          changelog     = "https://marketplace.visualstudio.com/items/ExiaHuang.dictionary/changelog";
+          license = lib.licenses.gpl3Only;
+        };
+      };
+
       file-icons.file-icons = buildVscodeMarketplaceExtension {
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/file-icons.file-icons/changelog";
