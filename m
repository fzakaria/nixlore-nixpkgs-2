From: "Nicolas Jeannerod" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from @vbgl
Date: Tue, 06 Jun 2023 12:41:37 +0000
Message-ID: <236273.patch.305025880693@nixpkgs.nixlore.dev>
In-Reply-To: <236273@nixpkgs.nixlore.dev>
References: <236273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236273/commits/3050258806935959b7bc0498f4fd6eb2307f762f
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/development/ocaml-modules/memtrace/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/memtrace/default.nix b/pkgs/development/ocaml-modules/memtrace/default.nix
index ff08139de063..66a008186c59 100644
--- a/pkgs/development/ocaml-modules/memtrace/default.nix
+++ b/pkgs/development/ocaml-modules/memtrace/default.nix
@@ -12,7 +12,7 @@ buildDunePackage rec {
     sha256 = "sha256-y/Xz04CMFfRIzrDzGot16zEQsBMNc4J5s/q0VERcj04=";
   };
 
-  duneVersion = "3";
+  minimalOCamlVersion = "4.11";
 
   meta = with lib; {
     homepage = "https://github.com/janestreet/${pname}";
