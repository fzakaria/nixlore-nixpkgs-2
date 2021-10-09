From: "Jim Garrison" <jim@garrison.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] ekam: Add line breaks to longDescription
Date: Sat, 09 Oct 2021 02:44:53 +0000
Message-ID: <141064.patch.be65832c3df8@nixpkgs.nixlore.dev>
In-Reply-To: <141064@nixpkgs.nixlore.dev>
References: <141064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141064/commits/be65832c3df848cd88a12d89d8c57d06909743dd
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/garrison/nixpkgs/commit/1b76d8814058c253b8e5d5086415347735b91562#r58215208
---
 pkgs/development/tools/build-managers/ekam/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/ekam/default.nix b/pkgs/development/tools/build-managers/ekam/default.nix
index a5d7b759aa22..9247a2b21302 100644
--- a/pkgs/development/tools/build-managers/ekam/default.nix
+++ b/pkgs/development/tools/build-managers/ekam/default.nix
@@ -55,7 +55,9 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = ''Build system ("make" in reverse)'';
     longDescription = ''
-      Ekam ("make" spelled backwards) is a build system which automatically figures out what to build and how to build it purely based on the source code. No separate "makefile" is needed.
+      Ekam ("make" spelled backwards) is a build system which automatically
+      figures out what to build and how to build it purely based on the
+      source code. No separate "makefile" is needed.
     '';
     homepage = "https://github.com/capnproto/ekam";
     license = licenses.asl20;
