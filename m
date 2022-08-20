From: "Skyler" <skyler3665@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix a typo in the lib.foldr docstring
Date: Sat, 20 Aug 2022 22:59:58 +0000
Message-ID: <187652.patch.d61bc96d16ca@nixpkgs.nixlore.dev>
In-Reply-To: <187652@nixpkgs.nixlore.dev>
References: <187652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187652/commits/d61bc96d16ca288c69b798b8e31eca64050098e3
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- This quote mark should be a backtick
- Using a quote mark instead of a backtick breaks formatting when rendering the docs
---
 lib/lists.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 36056e18065e..602b13cf69cf 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -36,7 +36,7 @@ rec {
   forEach = xs: f: map f xs;
 
   /* “right fold” a binary function `op` between successive elements of
-     `list` with `nul' as the starting value, i.e.,
+     `list` with `nul` as the starting value, i.e.,
      `foldr op nul [x_1 x_2 ... x_n] == op x_1 (op x_2 ... (op x_n nul))`.
 
      Type: foldr :: (a -> b -> b) -> b -> [a] -> b
