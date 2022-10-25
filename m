From: "Emilia Bopp" <contact@ebopp.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fix syntax error in Lua documentation
Date: Tue, 25 Oct 2022 20:35:26 +0000
Message-ID: <197789.patch.8bec7996cc29@nixpkgs.nixlore.dev>
In-Reply-To: <197789@nixpkgs.nixlore.dev>
References: <197789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197789/commits/8bec7996cc29c64b8bb402241597ad4141d01406
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/lua.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
index 17b80f07d3e1..c070aa59d287 100644
--- a/doc/languages-frameworks/lua.section.md
+++ b/doc/languages-frameworks/lua.section.md
@@ -200,7 +200,7 @@ luaposix = buildLuarocksPackage {
 The `buildLuarocksPackage` delegates most tasks to luarocks:
 
 * it adds `luarocks` as an unpacker for `src.rock` files (zip files really).
-* configurePhase` writes a temporary luarocks configuration file which location
+* `configurePhase` writes a temporary luarocks configuration file which location
 is exported via the environment variable `LUAROCKS_CONFIG`.
 * the `buildPhase` does nothing.
 * `installPhase` calls `luarocks make --deps-mode=none --tree $out` to build and
