From: "Henri Rosten" <henri.rosten@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/88] ffmpeg: 4.4.3 -> 4.4.4
Date: Sun, 18 Jun 2023 16:11:14 +0000
Message-ID: <238445.patch.d6de4f97cda7@nixpkgs.nixlore.dev>
In-Reply-To: <238445@nixpkgs.nixlore.dev>
References: <238445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238445/commits/d6de4f97cda729a24d23b42ed32a1aff84ad3218
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Henri Rosten <henri.rosten@unikie.com>
(cherry picked from commit ea5c5d44dbe2a399e8ab6df2d9b8fac3c7f49d6b different
src hash because 22.11 still fetches the bz2 file)
---
 pkgs/development/libraries/ffmpeg/4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/4.nix b/pkgs/development/libraries/ffmpeg/4.nix
index ac88df930768..11bcf5745661 100644
--- a/pkgs/development/libraries/ffmpeg/4.nix
+++ b/pkgs/development/libraries/ffmpeg/4.nix
@@ -1,8 +1,8 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix (rec {
-  version = "4.4.3";
+  version = "4.4.4";
   branch = version;
-  sha256 = "sha256-M7jC281TD+HbVxBBU0Vgm0yiJ70NoeOpMy27DxH9Jzo=";
+  sha256 = "sha256-R7H79wosCQ2cD65ZENoRxkBsqSQIu2nYyTXNRsYix84=";
 
 } // args)
