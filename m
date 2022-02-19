From: "boogewooge" <56923667+boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update default.nix
Date: Sat, 19 Feb 2022 18:43:09 +0000
Message-ID: <160935.patch.20a0ad3d314d@nixpkgs.nixlore.dev>
In-Reply-To: <160935@nixpkgs.nixlore.dev>
References: <160935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160935/commits/20a0ad3d314d90cdeded24e3d607c775d246d897
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/nheko/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
index 1a60ee928d8f..17770e4b6b43 100644
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nheko/default.nix
@@ -85,7 +85,7 @@ mkDerivation rec {
     ''
     + lib.optionalString voipSupport ''
       # add gstreamer plugins path to the wrapper
-      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0" \
     ''
    + ")";
 
