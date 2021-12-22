From: "Vanilla" <osu_Vanilla@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vsce/denigmaapp.denigma: Init at 0.0.11
Date: Wed, 22 Dec 2021 10:42:46 +0000
Message-ID: <151734.patch.96ad22db9472@nixpkgs.nixlore.dev>
In-Reply-To: <151734@nixpkgs.nixlore.dev>
References: <151734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151734/commits/96ad22db9472caef6aa35b263e74b1861fc3c2a8
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 45ecb7e3b023..de1fd3bd169a 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -424,6 +424,15 @@ let
         };
       };
 
+      denigmaapp.denigma = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          publisher = "denigmaapp";
+          name = "denigma";
+          version = "0.0.11";
+          sha256 = "0r3hss25myf3x3c3cm7acakyi26bcygvq29sh90mcsxzk1g0bivc";
+        };
+      };
+
       denoland.vscode-deno = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "vscode-deno";
