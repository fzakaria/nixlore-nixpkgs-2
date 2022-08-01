From: "Jan Schmitt" <git@smittie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luaPackages.protobuf: add maintainer
Date: Mon, 01 Aug 2022 21:27:42 +0000
Message-ID: <184637.patch.74b9a946d07b@nixpkgs.nixlore.dev>
In-Reply-To: <184637@nixpkgs.nixlore.dev>
References: <184637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184637/commits/74b9a946d07bbe504703afacedee5c60b2119d10
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv           | 2 +-
 pkgs/development/lua-modules/generated-packages.nix | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index 85e6cb9c1569..58485be9a47e 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -39,7 +39,7 @@ lua-cmsgpack,,,,,,
 lua-iconv,,,,,,
 lua-lsp,,,,,,
 lua-messagepack,,,,,,
-lua-protobuf,,,,,,
+lua-protobuf,,,,,,lockejan
 lua-resty-http,,,,,,
 lua-resty-jwt,,,,,,
 lua-resty-openidc,,,,,,
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 60717f5627b3..f8dea05e50a5 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1190,6 +1190,7 @@ buildLuarocksPackage {
   meta = {
     homepage = "https://github.com/starwing/lua-protobuf";
     description = "protobuf data support for Lua";
+    maintainers = with lib.maintainers; [ lockejan ];
     license.fullName = "MIT";
   };
 }) {};
