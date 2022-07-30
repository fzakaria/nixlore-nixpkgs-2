From: "CompEng0001" <40290417+CompEng0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] Random Fractal Inc, fixed missing lib.
Date: Sat, 30 Jul 2022 15:38:40 +0000
Message-ID: <183988.patch.d773938582ac@nixpkgs.nixlore.dev>
In-Reply-To: <183988@nixpkgs.nixlore.dev>
References: <183988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183988/commits/d773938582ac3592381d50f1f8c39502e86e261d
X-GitHub-Login: CompEng0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index e8b6e04e5bd5..be817f14d378 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1994,7 +1994,7 @@ let
           version = "2.3.0";
           shar256 = "DaI1/6IMQ44HrBM9tc04DGZmdlLdk1lVVMkMCa6cMHA=";
         };
-        meta = {
+        meta = with lib; {
           changelog = "https://github.com/RandomFractals/vscode-data-preview/blob/master/CHANGELOG.md";
           description = "Data Preview u7533 extension for importing outbox_tray viewing mag_right slicing hocho dicing game_die charting bar_chart & exporting inbox_tray large .json array .arrow .avro .parquet data files, .config .env .properties .ini .yml configurations files, .csv/.tsv & .xlsx/.xlsb Excel files and .md markdown tables with Perspective - streaming data analytics WebAssembly library.";
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=RandomFractalsInc.vscode-data-preview";
