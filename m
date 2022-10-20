From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudnn: fix 8.6.0 src url after upstream change
Date: Thu, 20 Oct 2022 21:43:19 +0000
Message-ID: <196983.patch.f6f80b0493c4@nixpkgs.nixlore.dev>
In-Reply-To: <196983@nixpkgs.nixlore.dev>
References: <196983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196983/commits/f6f80b0493c449193b06fa5a1101312b8ae61f51
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/cudnn/extension.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/cudnn/extension.nix b/pkgs/development/libraries/science/math/cudnn/extension.nix
index 3804361e0ea7..ac22faeabb02 100644
--- a/pkgs/development/libraries/science/math/cudnn/extension.nix
+++ b/pkgs/development/libraries/science/math/cudnn/extension.nix
@@ -141,7 +141,7 @@ final: prev: let
         supportedCudaVersions = [ "10.2" ];
       }
       rec {
-        fileVersion = "11.7";
+        fileVersion = "11.8";
         fullVersion = "8.6.0.163";
         hash = "sha256-u8OW30cpTGV+3AnGAGdNYIyxv8gLgtz0VHBgwhcRFZ4=";
         url = "${urlPrefix}/v${majorMinorPatch fullVersion}/local_installers/${fileVersion}/cudnn-linux-x86_64-${fullVersion}_cuda${major fileVersion}-archive.tar.xz";
