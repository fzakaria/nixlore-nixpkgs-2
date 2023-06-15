From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/ocaml-modules/github/unix.nix
Date: Thu, 15 Jun 2023 11:21:46 +0000
Message-ID: <237910.patch.6332a53a3e9e@nixpkgs.nixlore.dev>
In-Reply-To: <237910@nixpkgs.nixlore.dev>
References: <237910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237910/commits/6332a53a3e9e3923e1948444ea818ef37e30f607
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ulrik Strid <ulrik.strid@outlook.com>
(cherry picked from commit 021d3b1b2fbcc5aa17b85757c5e6d20ba33c5537)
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
