From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg_5: 5.1.1 -> 5.1.2
Date: Sun, 25 Sep 2022 20:31:09 +0000
Message-ID: <192940.patch.cf0620cb2c1c@nixpkgs.nixlore.dev>
In-Reply-To: <192940@nixpkgs.nixlore.dev>
References: <192940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192940/commits/cf0620cb2c1c60dab20d7316d0091be5029f667b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/FFmpeg/FFmpeg/blob/n5.1.2/Changelog#L4
---
 pkgs/development/libraries/ffmpeg/5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/5.nix b/pkgs/development/libraries/ffmpeg/5.nix
index b16bd4ddf381..d09d7ccd1cec 100644
--- a/pkgs/development/libraries/ffmpeg/5.nix
+++ b/pkgs/development/libraries/ffmpeg/5.nix
@@ -5,8 +5,8 @@
 }@args:
 
 callPackage ./generic.nix (rec {
-  version = "5.1.1";
+  version = "5.1.2";
   branch = version;
-  sha256 = "sha256-zQ4W+QNCEmbVzN3t97g7nldUrvS596fwbOnkyALwVFs=";
+  sha256 = "sha256-OaC8yNmFSfFsVwYkZ4JGpqxzbAZs69tAn5UC6RWyLys=";
   darwinFrameworks = [ Cocoa CoreMedia VideoToolbox ];
 } // args)
