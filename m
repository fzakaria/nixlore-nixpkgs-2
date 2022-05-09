From: "Jayesh Bhoot" <jayesh@bhoot.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] promise_jsoo: replace legacy useDune2 with duneVersion
Date: Mon, 09 May 2022 13:47:23 +0000
Message-ID: <172194.patch.dfab57161818@nixpkgs.nixlore.dev>
In-Reply-To: <172194@nixpkgs.nixlore.dev>
References: <172194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172194/commits/dfab57161818ffd5ec163c169aaebc743e45114d
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/promise_jsoo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/promise_jsoo/default.nix b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
index a2c49a70b7bf..f7035b959f93 100644
--- a/pkgs/development/ocaml-modules/promise_jsoo/default.nix
+++ b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
@@ -7,7 +7,7 @@ buildDunePackage rec {
   pname = "promise_jsoo";
   version = "0.3.1";
   minimumOCamlVersion = "4.08";
-  useDune2 = lib.versionAtLeast ocaml.version "4.08";
+  duneVersion = "3";
 
   src = fetchurl {
     url = "https://github.com/${owner}/${pname}/releases/download/v${version}/${pname}-v${version}.tbz";
