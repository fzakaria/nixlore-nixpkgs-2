From: "Barry Moore" <3086255+chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use with maintainers to avoid duplication
Date: Sun, 03 Oct 2021 14:55:10 +0000
Message-ID: <140381.patch.414ddabcb322@nixpkgs.nixlore.dev>
In-Reply-To: <140381@nixpkgs.nixlore.dev>
References: <140381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140381/commits/414ddabcb3223fb1f63010b4ec04c913797dd24d
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/fnlfmt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/fnlfmt/default.nix b/pkgs/development/tools/fnlfmt/default.nix
index a5bf3077184d..86ca6b843d24 100644
--- a/pkgs/development/tools/fnlfmt/default.nix
+++ b/pkgs/development/tools/fnlfmt/default.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation rec {
     homepage = "https://git.sr.ht/~technomancy/fnlfmt";
     license = licenses.lgpl3Plus;
     platforms = lua.meta.platforms;
-    maintainers = [ maintainers.gpanders maintainers.chiroptical ];
+    maintainers = with maintainers; [ gpanders chiroptical ];
   };
 }
