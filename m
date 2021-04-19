From: "iko" <ilyakooo0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] removed trailing whitespace
Date: Mon, 19 Apr 2021 17:03:25 +0000
Message-ID: <119883.patch.93fc3eb18df6@nixpkgs.nixlore.dev>
In-Reply-To: <119883@nixpkgs.nixlore.dev>
References: <119883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119883/commits/93fc3eb18df641d375af6c34b36e29c583404d2a
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/nix/default.nix b/pkgs/tools/typesetting/tex/nix/default.nix
index 90d249feb5f2..2f750c5f5c62 100644
--- a/pkgs/tools/typesetting/tex/nix/default.nix
+++ b/pkgs/tools/typesetting/tex/nix/default.nix
@@ -75,7 +75,7 @@ rec {
                 else if dep.type == "tex" then [".tex" ""]
                 else [""];
               fn = pkgs.lib.findFirst (fn: builtins.pathExists fn) null
-                (builtins.concatLists 
+                (builtins.concatLists
                   (map (path: map (ext: toString "${path}/${dep.name}${ext}") exts) searchPath')
                 );
             in if fn != null then [{key = fn;}] ++ xs
