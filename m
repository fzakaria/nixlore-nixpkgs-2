From: =?utf-8?q?Marcial_Gai=C3=9Fert?= <uni@gaisseml.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.scalameta.metals: 1.12.18 -> 1.20.0
Date: Mon, 24 Oct 2022 15:58:13 +0000
Message-ID: <197586.patch.6d90b301aff1@nixpkgs.nixlore.dev>
In-Reply-To: <197586@nixpkgs.nixlore.dev>
References: <197586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197586/commits/6d90b301aff1e836786b8c9c1f72ab8864eb8342
X-GitHub-Login: marzipankaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index bcf73969c161..01e80d1f3e6a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2178,8 +2178,8 @@ let
         mktplcRef = {
           name = "metals";
           publisher = "scalameta";
-          version = "1.12.18";
-          sha256 = "104h3qfdn0y4138g3mdw1209qqh3mj3jsdsbzpnw2plk1cmr3nx5";
+          version = "1.20.0";
+          sha256 = "3EjXzSMBIim13dRP1fBmbV/OtLmBjvcmjDXwYoeGfLA=";
         };
         meta = {
           license = lib.licenses.asl20;
