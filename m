From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.dracula-theme.theme-dracula: shorten description
Date: Mon, 22 Feb 2021 20:48:58 +0000
Message-ID: <114032.patch.65379ace0496@nixpkgs.nixlore.dev>
In-Reply-To: <114032@nixpkgs.nixlore.dev>
References: <114032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114032/commits/65379ace04964ab7d105be64fcb0997479ccfc1e
X-GitHub-Login: tbidne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index ffe0eb49b8e0..cc0a3af1b2cb 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -198,7 +198,7 @@ let
         };
         meta = with lib; {
           changelog = "https://marketplace.visualstudio.com/items/dracula-theme.theme-dracula/changelog";
-          description = "Official Dracula Theme. A dark theme for many editors, shells, and more.";
+          description = "Dark theme for many editors, shells, and more";
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=dracula-theme.theme-dracula";
           homepage = "https://draculatheme.com/";
           license = licenses.mit;
