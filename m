From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/shells/zsh/zsh-clipboard/default.nix
Date: Mon, 08 Mar 2021 20:06:58 +0000
Message-ID: <115450.patch.98484b06d994@nixpkgs.nixlore.dev>
In-Reply-To: <115450@nixpkgs.nixlore.dev>
References: <115450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115450/commits/98484b06d9945328fac383d440939d95a77e76d2
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-clipboard/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/zsh/zsh-clipboard/default.nix b/pkgs/shells/zsh/zsh-clipboard/default.nix
index 9e8256906814..114e0bfd7dc5 100644
--- a/pkgs/shells/zsh/zsh-clipboard/default.nix
+++ b/pkgs/shells/zsh/zsh-clipboard/default.nix
@@ -22,6 +22,6 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.mit;
     maintainers = with maintainers; [ bb2020 ];
-    platforms = with platforms; unix;
+    platforms = platforms.unix;
   };
 }
