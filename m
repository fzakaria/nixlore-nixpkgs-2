From: "Craftman7" <zezetta@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] saladbind: comply with editorconfig
Date: Wed, 23 Mar 2022 03:05:49 +0000
Message-ID: <165359.patch.4d421d38e425@nixpkgs.nixlore.dev>
In-Reply-To: <165359@nixpkgs.nixlore.dev>
References: <165359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165359/commits/4d421d38e425341adbc5a13ccd4eb518de540438
X-GitHub-Login: Craftzman7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/saladbind/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/saladbind/default.nix b/pkgs/applications/misc/saladbind/default.nix
index bc8f7273804c..493fd5e59e87 100644
--- a/pkgs/applications/misc/saladbind/default.nix
+++ b/pkgs/applications/misc/saladbind/default.nix
@@ -29,4 +29,4 @@ let
 in writeShellScriptBin "saladbind" ''
   pushd ${srcAndDependencies}/lib/node_modules/
   ${nodejs}/bin/node ${srcAndDependencies}/lib/node_modules/saladbind/src/index.js # TODO: implement an actual workaround
-''
\ No newline at end of file
+''
