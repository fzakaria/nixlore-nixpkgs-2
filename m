From: "locallycompact" <dan.firth@homotopic.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Update pkgs/development/ocaml-modules/luv/default.nix
Date: Sun, 14 Mar 2021 11:11:13 +0000
Message-ID: <116302.patch.19c3801e3df8@nixpkgs.nixlore.dev>
In-Reply-To: <116302@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302/commits/19c3801e3df82838970400cf9dff0d8fcbc4784a
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sterni <sternenseemann@systemli.org>
---
 pkgs/development/ocaml-modules/luv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
index 38e940ac8340..a6c28f390440 100644
--- a/pkgs/development/ocaml-modules/luv/default.nix
+++ b/pkgs/development/ocaml-modules/luv/default.nix
@@ -10,7 +10,7 @@ buildDunePackage rec {
     sha256 = "119nv250fsadvrs94nwzk7qvlwr0kvcpkbwcmfkh13byg8nhkn1m";
   };
 
-  propagatedBuildInputs = [ ctypes ];
+  propagatedBuildInputs = [ ctypes result ];
 
   meta = with lib; {
     homepage = "https://github.com/aantron/luv";
