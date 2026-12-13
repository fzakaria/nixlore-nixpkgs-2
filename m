From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yt-dlp, python3Packages.yt-dlp-ejs: add maintainer
Date: Sun, 13 Dec 2026 01:42:05 +0000
Message-ID: <601632.patch.512a77fff1df@nixpkgs.nixlore.dev>
In-Reply-To: <601632@nixpkgs.nixlore.dev>
References: <601632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601632/commits/512a77fff1df5b8dca0513fd2c08cce96b94f0f4
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/yt-dlp/package.nix                     | 1 +
 pkgs/development/python-modules/yt-dlp-ejs/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index d5b552b71a01..a31406fd4e14 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -178,6 +178,7 @@ python3Packages.buildPythonApplication rec {
     maintainers = with lib.maintainers; [
       SuperSandro2000
       _4evy
+      zowoq
     ];
   };
 }
diff --git a/pkgs/development/python-modules/yt-dlp-ejs/default.nix b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
index f117a988b1db..2979e0c486c7 100644
--- a/pkgs/development/python-modules/yt-dlp-ejs/default.nix
+++ b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
@@ -60,6 +60,7 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [
       SuperSandro2000
       _4evy
+      zowoq
     ];
   };
 }
