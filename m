From: "boogewooge" <56923667+boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update default.nix
Date: Sat, 19 Feb 2022 18:43:07 +0000
Message-ID: <160935.patch.218ddd7aa1d3@nixpkgs.nixlore.dev>
In-Reply-To: <160935@nixpkgs.nixlore.dev>
References: <160935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160935/commits/218ddd7aa1d3d9b9145f821d80d62f225b551cfc
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/nheko/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
index 7860f3fa2208..964ca8522b84 100644
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nheko/default.nix
@@ -85,7 +85,7 @@ mkDerivation rec {
     ''
     + lib.optionalString voipSupport ''
       # add gstreamer plugins path to the wrapper
-      qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
     ''
    + ")";
 
