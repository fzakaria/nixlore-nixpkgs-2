From: "David Richey" <darichey1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.haskell.haskell: 1.8.0 -> 2.2.0
Date: Mon, 06 Jun 2022 04:43:13 +0000
Message-ID: <176507.patch.dbe99b573cdf@nixpkgs.nixlore.dev>
In-Reply-To: <176507@nixpkgs.nixlore.dev>
References: <176507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176507/commits/dbe99b573cdf265f201165f45e025b4d325b582c
X-GitHub-Login: darichey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index ad934c705440..1e22ec4dff90 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1157,8 +1157,8 @@ let
         mktplcRef = {
           name = "haskell";
           publisher = "haskell";
-          version = "1.8.0";
-          sha256 = "sha256-+k8XT2COe9Z8HvZvcrzfVuocRcxXBrVoNHDT/uKK7Hs=";
+          version = "2.2.0";
+          sha256 = "sha256-YGPytmI4PgH6GQuWaRF5quiKGoOabkv7On+WVupI92E=";
         };
         meta = with lib; {
           license = licenses.mit;
