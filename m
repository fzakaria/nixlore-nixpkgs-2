From: "Mica" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/applications/video/prism/default.nix
Date: Thu, 06 May 2021 01:21:43 +0000
Message-ID: <121869.patch.1dd1e9fa3265@nixpkgs.nixlore.dev>
In-Reply-To: <121869@nixpkgs.nixlore.dev>
References: <121869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121869/commits/1dd1e9fa3265d0e7e678588bb3ad9b7ac24d7051
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Maciej Krüger <mkg20001@gmail.com>
---
 pkgs/applications/video/prism/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/prism/default.nix b/pkgs/applications/video/prism/default.nix
index 4929b55bf8ae..bea50a79fe65 100644
--- a/pkgs/applications/video/prism/default.nix
+++ b/pkgs/applications/video/prism/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoModule, fetchFromGitHub }:
+{ stdenv, lib, buildGoModule, fetchFromGitHub }:
 
 buildGoModule rec {
   pname = "prism";
