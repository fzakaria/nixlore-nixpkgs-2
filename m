From: "Erlend Hamberg" <erlend@hamberg.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang-ls: 0.35.0 -> 0.41.2
Date: Wed, 24 Aug 2022 14:31:34 +0000
Message-ID: <188183.patch.d831b5e8dc29@nixpkgs.nixlore.dev>
In-Reply-To: <188183@nixpkgs.nixlore.dev>
References: <188183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188183/commits/d831b5e8dc295beed8e81ae14baa88bb8ab11480
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/erlang-ls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/erlang-ls/default.nix b/pkgs/development/beam-modules/erlang-ls/default.nix
index a2739e4b6f6f..a0e3b142a0fc 100644
--- a/pkgs/development/beam-modules/erlang-ls/default.nix
+++ b/pkgs/development/beam-modules/erlang-ls/default.nix
@@ -1,7 +1,7 @@
 { fetchFromGitHub, fetchgit, fetchHex, rebar3Relx, buildRebar3, rebar3-proper
 , stdenv, writeScript, lib }:
 let
-  version = "0.35.0";
+  version = "0.41.2";
   owner = "erlang-ls";
   repo = "erlang_ls";
   deps = import ./rebar-deps.nix {
@@ -19,7 +19,7 @@ rebar3Relx {
   inherit version;
   src = fetchFromGitHub {
     inherit owner repo;
-    sha256 = "sha256-5pGFLatcNqxpQZtu/qgwX88C8TZvk+U8ez2IGf+jgRA=";
+    sha256 = "sha256-LUgiQtK0OsdTmg1jEdxJ0x+39U3PXoFYsGlOv4l7/Ig=";
     rev = version;
   };
   releaseType = "escript";
