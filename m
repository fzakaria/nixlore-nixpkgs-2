From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ionide.ionide-fsharp: 5.10.1 -> 5.11.0
Date: Wed, 16 Feb 2022 13:24:05 +0000
Message-ID: <160330.patch.cf1c05d8ca21@nixpkgs.nixlore.dev>
In-Reply-To: <160330@nixpkgs.nixlore.dev>
References: <160330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160330/commits/cf1c05d8ca217e9aee793eeac725515a679ee246
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 3db0f9d95267..76a26f70eaed 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -1073,8 +1073,8 @@ let
         mktplcRef = {
           name = "Ionide-fsharp";
           publisher = "Ionide";
-          version = "5.10.1";
-          sha256 = "sha256-LkWWgyh4khPyUgekVeO8ZzPK+1gTrS8d9Yz6/kHomr8=";
+          version = "5.11.0";
+          sha256 = "sha256-MBIG2E0snnqIdx4BUswb4PBg2QuWK/Eyz0DuQfjAPfw=";
         };
         meta = with lib; {
           changelog = "https://marketplace.visualstudio.com/items/Ionide.Ionide-fsharp/changelog";
