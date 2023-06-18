From: "Tim Kleinschmidt" <tim.kleinschmidt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.charliermarsh.ruff: 2023.22.0 -> 2023.24.0
Date: Sun, 18 Jun 2023 08:32:06 +0000
Message-ID: <238380.patch.d9dd89d3681f@nixpkgs.nixlore.dev>
In-Reply-To: <238380@nixpkgs.nixlore.dev>
References: <238380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238380/commits/d9dd89d3681f7ea298dc5cf7bdc87a99372e5f23
X-GitHub-Login: Azd325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update project urls
https://astral.sh/blog/announcing-astral-the-company-behind-ruff
---
 pkgs/applications/editors/vscode/extensions/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 319169b08c95..f84f17c35fb5 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -651,15 +651,15 @@ let
         mktplcRef = {
           name = "ruff";
           publisher = "charliermarsh";
-          version = "2023.22.0";
-          sha256 = "sha256-RhEDf/EbUD5YdHDyoZwr68OfOgKfkSXJFsKcLHC5bcc=";
+          version = "2023.24.0";
+          sha256 = "sha256-wwunbseX/VxoU8mRDankDim6PQy8uwEhLXR4RUVo7Xw=";
         };
         meta = {
           license = lib.licenses.mit;
-          changelog = "https://github.com/charliermarsh/ruff-vscode/releases";
+          changelog = "https://github.com/astral-sh/ruff-vscode/releases";
           description = "Ruff extension for Visual Studio Code";
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=charliermarsh.ruff";
-          homepage = "https://github.com/charliermarsh/ruff-vscode/";
+          homepage = "https://github.com/astral-sh/ruff-vscode/";
           maintainers = [ lib.maintainers.azd325 ];
         };
       };
