From: "Isabelle" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/88] ffmpeg_5: 5.1.2 -> 5.1.3
Date: Sun, 18 Jun 2023 16:11:15 +0000
Message-ID: <238445.patch.6fec7c8ec950@nixpkgs.nixlore.dev>
In-Reply-To: <238445@nixpkgs.nixlore.dev>
References: <238445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238445/commits/6fec7c8ec950cdd6742577820b195e719195d93a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4e7276cc600d8dfe5e97482b48b8a8b619852f6f, different
src hash because 22.11 still fetches the bz2 file))
---
 pkgs/development/libraries/ffmpeg/5.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/5.nix b/pkgs/development/libraries/ffmpeg/5.nix
index b19c22a55f3a..efb466f65423 100644
--- a/pkgs/development/libraries/ffmpeg/5.nix
+++ b/pkgs/development/libraries/ffmpeg/5.nix
@@ -1,7 +1,8 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix (rec {
-  version = "5.1.2";
+  version = "5.1.3";
   branch = version;
-  sha256 = "sha256-OaC8yNmFSfFsVwYkZ4JGpqxzbAZs69tAn5UC6RWyLys=";
+  sha256 = "sha256-XVvvahHwxQBYj5hw7JZaMKzA1U2LHlNdplVKMpAtI20=";
 } // args)
+
