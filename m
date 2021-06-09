From: "Oliver Evans" <oliverevans96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.Gleam.gleam: init at 1.3.0
Date: Wed, 09 Jun 2021 08:42:21 +0000
Message-ID: <126329.patch.50aee36dfd31@nixpkgs.nixlore.dev>
In-Reply-To: <126329@nixpkgs.nixlore.dev>
References: <126329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126329/commits/50aee36dfd31b54ad8e7d938d3bd5e1c40bedb8f
X-GitHub-Login: OliverEvans96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index d9ac9f19f375..52f7a664ab8f 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -524,6 +524,15 @@ let
         };
       };
 
+      Gleam.gleam = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "gleam";
+          publisher = "Gleam";
+          version = "1.3.0";
+          sha256 = "sha256-w/DvNFZ4mEyaQhSh1m1idovzw/qegxPKUdKdq8qjpu0=";
+        };
+      };
+
       golang.Go = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "Go";
