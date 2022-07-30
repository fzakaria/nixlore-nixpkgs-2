From: "CompEng0001" <40290417+CompEng0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] removed maintainers, I am not in the master list
Date: Sat, 30 Jul 2022 15:38:38 +0000
Message-ID: <183988.patch.42a09ae80941@nixpkgs.nixlore.dev>
In-Reply-To: <183988@nixpkgs.nixlore.dev>
References: <183988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183988/commits/42a09ae80941c85b484eabb086b6e6a118078515
X-GitHub-Login: CompEng0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 64d19e002ee9..13d8a0525d6b 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -59,7 +59,6 @@ let
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=2gua.rainbow-brackets";
           homepage = "https://github.com/lcultx/rainbow-brackets";
           license = licenses.mit;
-          maintainers = with maintainers; [ CompEng0001 ];
         };
       };
 
