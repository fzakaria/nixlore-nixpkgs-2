From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/ocaml-modules/github/unix.nix
Date: Wed, 14 Jun 2023 05:39:46 +0000
Message-ID: <237686.patch.021d3b1b2fbc@nixpkgs.nixlore.dev>
In-Reply-To: <237686@nixpkgs.nixlore.dev>
References: <237686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237686/commits/021d3b1b2fbcc5aa17b85757c5e6d20ba33c5537
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ulrik Strid <ulrik.strid@outlook.com>
---
 pkgs/development/ocaml-modules/github/unix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/github/unix.nix b/pkgs/development/ocaml-modules/github/unix.nix
index 82dc6de6c052..342be1069ce9 100644
--- a/pkgs/development/ocaml-modules/github/unix.nix
+++ b/pkgs/development/ocaml-modules/github/unix.nix
@@ -7,7 +7,7 @@ buildDunePackage {
   inherit (github) version src;
 
   postPatch = ''
-    substituteInPlace unix/dune --replace 'github bytes' github
+    substituteInPlace unix/dune --replace 'github bytes' 'github'
   '';
 
   propagatedBuildInputs = [
