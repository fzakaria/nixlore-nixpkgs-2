From: "Gregory Anders" <8965202+gpanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fnlfmt: remove gpanders from maintainers
Date: Thu, 07 Jul 2022 13:20:59 +0000
Message-ID: <180521.patch.2dc170210f3e@nixpkgs.nixlore.dev>
In-Reply-To: <180521@nixpkgs.nixlore.dev>
References: <180521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180521/commits/2dc170210f3e56e2a73a1ee426b879a8b89030bb
X-GitHub-Login: gpanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fnlfmt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/fnlfmt/default.nix b/pkgs/development/tools/fnlfmt/default.nix
index 86ca6b843d24..aa34d0236524 100644
--- a/pkgs/development/tools/fnlfmt/default.nix
+++ b/pkgs/development/tools/fnlfmt/default.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation rec {
     homepage = "https://git.sr.ht/~technomancy/fnlfmt";
     license = licenses.lgpl3Plus;
     platforms = lua.meta.platforms;
-    maintainers = with maintainers; [ gpanders chiroptical ];
+    maintainers = with maintainers; [ chiroptical ];
   };
 }
