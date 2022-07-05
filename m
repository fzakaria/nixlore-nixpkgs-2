From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add lucperkins to list of maintainers
Date: Tue, 05 Jul 2022 17:57:29 +0000
Message-ID: <180266.patch.939f4c462563@nixpkgs.nixlore.dev>
In-Reply-To: <180266@nixpkgs.nixlore.dev>
References: <180266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180266/commits/939f4c4625638c70e4bf6a56255d5b062f626d62
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index ca8a9d4de5b3..95dab42b5694 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1531,6 +1531,7 @@ let
         };
         meta = {
           license = lib.licenses.mpl20;
+          maintainers = with lib.maintainers; [ lucperkins ];
         };
       };
 
