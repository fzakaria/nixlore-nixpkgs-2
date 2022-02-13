From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .editorconfig: remove emscripten
Date: Sun, 13 Feb 2022 20:39:53 +0000
Message-ID: <159895.patch.185e08ee8e03@nixpkgs.nixlore.dev>
In-Reply-To: <159895@nixpkgs.nixlore.dev>
References: <159895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159895/commits/185e08ee8e031fabc335c614b4fd4f237c0bddf1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed in fecc5d7bfff23a211278cb1e1fc2a9c2dbfb43ea
---
 .editorconfig | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/.editorconfig b/.editorconfig
index 72fb3f8967c2..17f92c50d169 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -80,7 +80,3 @@ trim_trailing_whitespace = unset
 
 [pkgs/tools/misc/timidity/timidity.cfg]
 trim_trailing_whitespace = unset
-
-
-[pkgs/top-level/emscripten-packages.nix]
-trim_trailing_whitespace = unset
