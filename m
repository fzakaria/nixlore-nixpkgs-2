From: "Yoav Lavi" <yoav@yoavlavi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] vscode-extensions.eamodio.gitlens: 13.4.0 -> 14.1.1
Date: Wed, 02 Aug 2023 17:28:35 +0000
Message-ID: <246827.patch.415013610e49@nixpkgs.nixlore.dev>
In-Reply-To: <246827@nixpkgs.nixlore.dev>
References: <246827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246827/commits/415013610e49b64668ad8e0dc36eb73391abc4cb
X-GitHub-Login: yoav-lavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 230f8c26dcbb..20e9dc56c4c1 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1161,8 +1161,8 @@ let
           # semver scheme, contrary to preview versions which are listed on
           # the VSCode Marketplace and use a calver scheme. We should avoid
           # using preview versions, because they expire after two weeks.
-          version = "13.4.0";
-          sha256 = "sha256-CYI62sWPlJNRP2KIkg4vQutIMC6gaCxtTVoOWZIS8Lw=";
+          version = "14.1.1";
+          sha256 = "sha256-eSN48IudpHYzT4u+S4b2I2pyEPyOwBCSL49awT/mzEE=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/eamodio.gitlens/changelog";
