From: "Mark" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-syntax-highlighting: Add regexp to list of highlighters
Date: Sun, 23 Oct 2022 13:42:50 +0000
Message-ID: <197375.patch.65521dc5dda5@nixpkgs.nixlore.dev>
In-Reply-To: <197375@nixpkgs.nixlore.dev>
References: <197375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197375/commits/65521dc5dda594f9cc9b2678a4450117381401af
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Highlighting regular expressions exists in zsh-syntax-highlighting, so let's add it to the list of possible highlighters.
---
 nixos/modules/programs/zsh/zsh-syntax-highlighting.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/zsh/zsh-syntax-highlighting.nix b/nixos/modules/programs/zsh/zsh-syntax-highlighting.nix
index 1eb53ccae52b..46bc4fcb87f4 100644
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
