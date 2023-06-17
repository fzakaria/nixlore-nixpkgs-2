From: "Tim Kleinschmidt" <tim.kleinschmidt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.charliermarsh.ruff: 2023.16.0 -> 2023.20.0
Date: Sat, 17 Jun 2023 13:32:58 +0000
Message-ID: <238269.patch.9ce21d63040e@nixpkgs.nixlore.dev>
In-Reply-To: <238269@nixpkgs.nixlore.dev>
References: <238269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238269/commits/9ce21d63040e081d3fec5fc2c8744a87ba64ff94
X-GitHub-Login: Azd325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 426ae88e976f..1a151657da96 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -651,8 +651,8 @@ let
         mktplcRef = {
           name = "ruff";
           publisher = "charliermarsh";
-          version = "2023.16.0";
-          sha256 = "sha256-MCRfG2CmGXLX15Qv/cxuH8VE1lJLPs4tXlCNnFqm5lc=";
+          version = "2023.22.0";
+          sha256 = "sha256-RhEDf/EbUD5YdHDyoZwr68OfOgKfkSXJFsKcLHC5bcc=";
         };
         meta = {
           license = lib.licenses.mit;
