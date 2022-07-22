From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] vscode-extensions.eamodio.gitlens: 12.1.1 -> 12.1.2
Date: Fri, 22 Jul 2022 17:53:35 +0000
Message-ID: <182493.patch.91e80ce0f4b0@nixpkgs.nixlore.dev>
In-Reply-To: <182493@nixpkgs.nixlore.dev>
References: <182493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182493/commits/91e80ce0f4b0d0a096f1731abfe0884e42bcebac
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 551d898cdf56..1e935993d232 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -783,8 +783,8 @@ let
         mktplcRef = {
           name = "gitlens";
           publisher = "eamodio";
-          version = "12.1.1";
-          sha256 = "0i1wxgc61rrf11zff0481dg9s2lmv1ngpwx8nb2ygf6lh0axr7cj";
+          version = "12.1.2";
+          sha256 = "0wpmfrfpi6wl9v3dknx2qr2m74azpcw8bvhac21v67w6jxnl3jd9";
         };
         meta = with lib; {
           changelog = "https://marketplace.visualstudio.com/items/eamodio.gitlens/changelog";
