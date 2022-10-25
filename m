From: "s-ol" <s+removethis@s-ol.nu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luaPackages.luafilesystem: 1.7.0 -> 1.8.0
Date: Tue, 25 Oct 2022 09:29:05 +0000
Message-ID: <197701.patch.4e8c7697f2a4@nixpkgs.nixlore.dev>
In-Reply-To: <197701@nixpkgs.nixlore.dev>
References: <197701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197701/commits/4e8c7697f2a4e99a2a5314410dc41002737f5514
X-GitHub-Login: s-ol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New version brings support for Lua 5.4.
http://lunarmodules.github.io/luafilesystem/#history

Close #196932
---
 maintainers/scripts/luarocks-packages.csv | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index d60b6911ec77..49bc50ae6131 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -63,7 +63,7 @@ luaepnf,,,,,,
 luaevent,,,,,,
 luaexpat,,,,1.4.1-1,,arobyn flosse
 luaffi,,,http://luarocks.org/dev,,,
-luafilesystem,,,,1.7.0-2,,flosse
+luafilesystem,,,,1.8.0-1,,flosse
 lualogging,,,,,,
 luaossl,,,,,5.1,
 luaposix,,,,34.1.1-1,,vyp lblasc
