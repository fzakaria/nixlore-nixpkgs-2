From: "Ian McFarlane" <i.mcfarlane2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixed trailing whitespace
Date: Tue, 23 Aug 2022 20:37:34 +0000
Message-ID: <188086.patch.835b707d8324@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086/commits/835b707d8324133014e39dd67b690b93a10066fb
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 7583950f060e..a978a08ce1f7 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -161,7 +161,7 @@ let
       # For bundling Widevine (DRM), might be replaceable via bundle_widevine_cdm=true in gnFlags:
       ./patches/widevine-79.patch
       # for declarative extension installation
-      # (search for extensions at CHROMIUM_EXTENSION_DIRECTORY instead of 
+      # (search for extensions at CHROMIUM_EXTENSION_DIRECTORY instead of
       # /usr/share/chromium/extensions)
       ./patches/extension-search-path.patch
     ];
