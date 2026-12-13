From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yt-dlp: remove literal quotes from wrapper PATH
Date: Sun, 13 Dec 2026 22:17:30 +0000
Message-ID: <602072.patch.ba7039389524@nixpkgs.nixlore.dev>
In-Reply-To: <602072@nixpkgs.nixlore.dev>
References: <602072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602072/commits/ba7039389524137655cbe6a2669bbacb2c35a2fa
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/yt/yt-dlp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index d5b552b71a01..c47b4f7b917f 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -122,7 +122,7 @@ python3Packages.buildPythonApplication rec {
       "--prefix"
       "PATH"
       ":"
-      ''"${lib.makeBinPath packagesToBinPath}"''
+      (lib.makeBinPath packagesToBinPath)
     ];
 
   checkPhase = ''
