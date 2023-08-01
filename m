From: "Daniel Carosone" <dan@geek.com.au>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_vscode-extensions.serayuzgur.crates:_0.5.10_?= =?utf-8?q?=E2=86=92_0.6.0?=
Date: Tue, 01 Aug 2023 00:32:55 +0000
Message-ID: <246462.patch.7e9bd8747ee4@nixpkgs.nixlore.dev>
In-Reply-To: <246462@nixpkgs.nixlore.dev>
References: <246462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246462/commits/7e9bd8747ee4006f067f094e0843513de0a482d5
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #246435
---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index add8ebaa250b..859a81c2c974 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2954,8 +2954,8 @@ let
         mktplcRef = {
           name = "crates";
           publisher = "serayuzgur";
-          version = "0.5.10";
-          sha256 = "1dbhd6xbawbnf9p090lpmn8i5gg1f7y8xk2whc9zhg4432kdv3vd";
+          version = "0.6.0";
+          sha256 = "080zd103vjrz86vllr1ricq2vi3hawn4534n492m7xdcry9l9dpc";
         };
         meta = {
           license = lib.licenses.mit;
