From: "voidzero" <github@voidzero.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-syntax-highlighting: add regexp to list of highlighters
Date: Sat, 07 Jan 2023 18:46:19 +0000
Message-ID: <209538.patch.29749d22a34d@nixpkgs.nixlore.dev>
In-Reply-To: <209538@nixpkgs.nixlore.dev>
References: <209538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209538/commits/29749d22a34db0f256bf4264669ef68e12769ab8
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zsh/zsh-syntax-highlighting.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/zsh/zsh-syntax-highlighting.nix b/nixos/modules/programs/zsh/zsh-syntax-highlighting.nix
index bc1101349283..cec4be1cb01e 100644
--- a/nixos/modules/programs/zsh/zsh-syntax-highlighting.nix
+++ b/nixos/modules/programs/zsh/zsh-syntax-highlighting.nix
@@ -26,6 +26,7 @@ in
           "brackets"
           "pattern"
           "cursor"
+          "regexp"
           "root"
           "line"
         ]));
