From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.lwt_ssl: minor cleaning
Date: Wed, 14 Sep 2022 05:40:02 +0000
Message-ID: <191146.patch.ed6b43507ecd@nixpkgs.nixlore.dev>
In-Reply-To: <191146@nixpkgs.nixlore.dev>
References: <191146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191146/commits/ed6b43507ecde579684989d32c86068d3bfb5a06
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lwt_ssl/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lwt_ssl/default.nix b/pkgs/development/ocaml-modules/lwt_ssl/default.nix
index 64decd8e5d63..c33f623529a6 100644
--- a/pkgs/development/ocaml-modules/lwt_ssl/default.nix
+++ b/pkgs/development/ocaml-modules/lwt_ssl/default.nix
@@ -4,9 +4,6 @@ buildDunePackage rec {
   pname = "lwt_ssl";
   version = "1.1.3";
 
-  minimumOCamlVersion = "4.02";
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "aantron";
     repo = "lwt_ssl";
