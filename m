From: "Vanilla" <neko@hydev.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.mvllow.rose-pine: init at 1.3.6
Date: Fri, 17 Sep 2021 04:39:04 +0000
Message-ID: <138225.patch.84f9192eb10a@nixpkgs.nixlore.dev>
In-Reply-To: <138225@nixpkgs.nixlore.dev>
References: <138225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138225/commits/84f9192eb10a5146e162ead956422f69e8892995
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index fcd0fa68f1ee..ad6fc97ea8a6 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -1106,6 +1106,18 @@ let
         };
       };
 
+      mvllow.rose-pine = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          publisher = "mvllow";
+          name = "rose-pine";
+          version = "1.3.6";
+          sha256 = "sha256-pKrwiA/ZArBfumT0VTauhINSDEbABWgBBzTZEE07wzk=";
+        };
+        meta = {
+          license = lib.licenses.mit;
+        };
+      };
+
       naumovs.color-highlight = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "color-highlight";
