From: "locallycompact" <dan.firth@homotopic.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update pkgs/development/ocaml-modules/extlib/default.nix
Date: Sun, 14 Mar 2021 11:11:12 +0000
Message-ID: <116302.patch.ee19647ec3a3@nixpkgs.nixlore.dev>
In-Reply-To: <116302@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302/commits/ee19647ec3a31350c5548f08b355060a09d9d279
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sterni <sternenseemann@systemli.org>
---
 pkgs/development/ocaml-modules/extlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/extlib/default.nix b/pkgs/development/ocaml-modules/extlib/default.nix
index 1f83856b8998..5bd97970e7ee 100644
--- a/pkgs/development/ocaml-modules/extlib/default.nix
+++ b/pkgs/development/ocaml-modules/extlib/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
   pname = "ocaml${ocaml.version}-extlib";
   version = "1.7.8";
 
- src = fetchurl {
+  src = fetchurl {
     url = "https://ygrek.org/p/release/ocaml-extlib/extlib-${version}.tar.gz";
     sha256 = "0npq4hq3zym8nmlyji7l5cqk6drx2rkcx73d60rxqh5g8dla8p4k";
   };
