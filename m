From: "Joscha" <joscha@plugh.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] vscode-extensions.4ops.terraform: 0.2.1 -> 0.2.5
Date: Sun, 26 Mar 2023 22:12:19 +0000
Message-ID: <223308.patch.eb5b44878104@nixpkgs.nixlore.dev>
In-Reply-To: <223308@nixpkgs.nixlore.dev>
References: <223308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223308/commits/eb5b448781049777ed97d7378004ec741373cdb6
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index a32fa9463187..169e6ec949f8 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -70,8 +70,8 @@ let
         mktplcRef = {
           publisher = "4ops";
           name = "terraform";
-          version = "0.2.1";
-          sha256 = "196026a89pizj8p0hqdgkyllj2spx2qwpynsaqjq17s8v15vk5dg";
+          version = "0.2.5";
+          sha256 = "sha256-y5LljxK8V9Fir9EoG8g9N735gISrlMg3czN21qF/KjI=";
         };
         meta = {
           license = lib.licenses.mit;
