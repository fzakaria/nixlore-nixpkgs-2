From: "boogewooge" <56923667+boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update default.nix
Date: Sat, 19 Feb 2022 18:43:05 +0000
Message-ID: <160935.patch.a6e5c97cc808@nixpkgs.nixlore.dev>
In-Reply-To: <160935@nixpkgs.nixlore.dev>
References: <160935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160935/commits/a6e5c97cc808d7af1aa6dc2c5a9f9ee964097fb7
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/nheko/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
index eb183b260c7e..dbf756f84df3 100644
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nheko/default.nix
@@ -82,7 +82,7 @@ mkDerivation rec {
   preFixup = ''
       qtWrapperArgs+=(--prefix QT_PLUGIN_PATH : ${lib.makeSearchPath "/lib/qt5/plugins" [ qtbase ]})
     ''
-    ++ lib.optionalString voipSupport ''
+    + lib.optionalString voipSupport ''
       # add gstreamer plugins path to the wrapper
       qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0" )
     '';
