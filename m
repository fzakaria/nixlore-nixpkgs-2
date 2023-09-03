From: "Ryan Cao" <70191398+ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.antfu.unocss: init at 0.55.6
Date: Sun, 03 Sep 2023 12:56:25 +0000
Message-ID: <253118.patch.7d8658fa2037@nixpkgs.nixlore.dev>
In-Reply-To: <253118@nixpkgs.nixlore.dev>
References: <253118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253118/commits/7d8658fa2037528cf2254a35db5208b0ce03d72c
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix          | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 6a4ee4ca30413..76e9b5f2819be 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -210,6 +210,20 @@ let
         };
       };
 
+      antfu.unocss = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          publisher = "antfu";
+          name = "unocss";
+          version = "0.55.6";
+          sha256 = "sha256-sFoQNv8LiD9/KC4jHmE31V55NINgCKrpVFtmZzAf8g0=";
+        };
+        meta = {
+          description = "UnoCSS for VS Code";
+          homepage = "https://github.com/unocss/unocss";
+          license = lib.licenses.mit;
+        };
+      };
+
       antyos.openscad = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "openscad";
