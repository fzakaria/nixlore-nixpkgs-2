From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.git-unix: Add git to propagatedBuildInputs
Date: Wed, 31 Aug 2022 00:35:59 +0000
Message-ID: <189045.patch.2b2e5df47812@nixpkgs.nixlore.dev>
In-Reply-To: <189045@nixpkgs.nixlore.dev>
References: <189045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189045/commits/2b2e5df47812fe5d2fc59b260bf422a07c3bf62a
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary to make ocamlPackages.plotkicadsch build.
---
 pkgs/development/ocaml-modules/git/unix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/git/unix.nix b/pkgs/development/ocaml-modules/git/unix.nix
index 3e5f464cea06..319613a73335 100644
--- a/pkgs/development/ocaml-modules/git/unix.nix
+++ b/pkgs/development/ocaml-modules/git/unix.nix
@@ -26,7 +26,7 @@ buildDunePackage {
     astring cohttp-lwt-unix decompress
     domain-name ipaddr mtime mirage-flow
     cstruct ptime mimic ca-certs-nss
-    tls tls-mirage
+    tls tls-mirage git
   ];
   checkInputs = [
     alcotest alcotest-lwt base64 ke
