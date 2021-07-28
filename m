From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/coq-modules/interval/default.nix
Date: Wed, 28 Jul 2021 13:15:56 +0000
Message-ID: <131818.patch.89bb826a1643@nixpkgs.nixlore.dev>
In-Reply-To: <131818@nixpkgs.nixlore.dev>
References: <131818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131818/commits/89bb826a164320c875a7c06976182f64cc968327
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/development/coq-modules/interval/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/coq-modules/interval/default.nix b/pkgs/development/coq-modules/interval/default.nix
index 1ced7a8b12b3..82d88b4a62ea 100644
--- a/pkgs/development/coq-modules/interval/default.nix
+++ b/pkgs/development/coq-modules/interval/default.nix
@@ -19,7 +19,6 @@ with lib; mkCoqDerivation rec {
   release."3.3.0".sha256 = "0lz2hgggzn4cvklvm8rpaxvwaryf37i8mzqajqgdxdbd8f12acsz";
   releaseRev = v: "interval-${v}";
 
-  extraBuildInputs = with coq.ocamlPackages; [ ocamlbuild findlib ];
   nativeBuildInputs = [ which autoconf ];
   propagatedBuildInputs = [ bignums coquelicot flocq ]
     ++ lib.optionals (versions.isGe "4.2.0" defaultVersion) [ gnuplot_qt ];
