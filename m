From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/misc/picocom/default.nix
Date: Tue, 22 Dec 2020 08:19:26 +0000
Message-ID: <107379.patch.7cf15e4df267@nixpkgs.nixlore.dev>
In-Reply-To: <107379@nixpkgs.nixlore.dev>
References: <107379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107379/commits/7cf15e4df26739a82825e84d93372b66ce92ad78
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/misc/picocom/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/misc/picocom/default.nix b/pkgs/tools/misc/picocom/default.nix
index 420e5b022cb2..1db8d00a9021 100644
--- a/pkgs/tools/misc/picocom/default.nix
+++ b/pkgs/tools/misc/picocom/default.nix
@@ -5,8 +5,6 @@
 , IOKit
 }:
 
-assert stdenv.isDarwin -> IOKit != null;
-
 stdenv.mkDerivation rec {
   pname = "picocom";
   # last tagged release is 3.1 but 3.2 is still considered a release
