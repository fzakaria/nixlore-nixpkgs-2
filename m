From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] ocamlPackages.cppo: remove unnecessary createFindlibDestdir
Date: Wed, 26 May 2021 14:47:56 +0000
Message-ID: <124504.patch.53fcfc27c3ca@nixpkgs.nixlore.dev>
In-Reply-To: <124504@nixpkgs.nixlore.dev>
References: <124504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124504/commits/53fcfc27c3cab66dbe62883801603bb9f2205f3a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/cppo/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/cppo/default.nix b/pkgs/development/tools/ocaml/cppo/default.nix
index 032f346bf9c3..16c51dfdeeed 100644
--- a/pkgs/development/tools/ocaml/cppo/default.nix
+++ b/pkgs/development/tools/ocaml/cppo/default.nix
@@ -54,8 +54,6 @@ stdenv.mkDerivation {
 
   inherit meta;
 
-  createFindlibDestdir = true;
-
   makeFlags = [ "PREFIX=$(out)" ];
 
   preBuild = ''
