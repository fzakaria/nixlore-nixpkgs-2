From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.timonwong.shellcheck: 0.193 -> 0.26.3
Date: Mon, 14 Nov 2022 16:17:37 +0000
Message-ID: <201200.patch.9aad525eac92@nixpkgs.nixlore.dev>
In-Reply-To: <201200@nixpkgs.nixlore.dev>
References: <201200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201200/commits/9aad525eac929e5c1e5285226f8cb5a6981335b9
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index e866c25e29d0..364b9e237fa7 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2478,8 +2478,8 @@ let
         mktplcRef = {
           name = "shellcheck";
           publisher = "timonwong";
-          version = "0.19.3";
-          sha256 = "0l8fbim19jgcdgxxgidnhdczxvhls920vrffwrac8k1y34lgfl3v";
+          version = "0.26.3";
+          sha256 = "GlyOLc2VrRnA50MkaG83qa0yLUyJYwueqEO+ZeAStYs=";
         };
         nativeBuildInputs = [ jq moreutils ];
         postInstall = ''
