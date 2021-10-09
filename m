From: "Jim Garrison" <jim@garrison.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] ekam: simplify comment in capnproto/default.nix
Date: Sat, 09 Oct 2021 02:44:50 +0000
Message-ID: <141064.patch.6ecdd5dadea2@nixpkgs.nixlore.dev>
In-Reply-To: <141064@nixpkgs.nixlore.dev>
References: <141064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141064/commits/6ecdd5dadea26b48ba01fe7a12872b5d7c7e24f5
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/capnproto/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/capnproto/default.nix b/pkgs/development/libraries/capnproto/default.nix
index 0228f9a0efa7..0eaf6eda07a5 100644
--- a/pkgs/development/libraries/capnproto/default.nix
+++ b/pkgs/development/libraries/capnproto/default.nix
@@ -4,10 +4,7 @@ stdenv.mkDerivation rec {
   pname = "capnproto";
   version = "0.9.0";
 
-  # We fetch from GitHub, rather than use a release tarball, so that
-  # ekam (pkgs/development/tools/build-managers/ekam/default.nix) will
-  # build successfully.  Building ekam requires certain ekam rule
-  # files that are in capnproto.git but are not in release tarballs.
+  # release tarballs are missing some ekam rules
   src = fetchFromGitHub {
     owner = "capnproto";
     repo = "capnproto";
