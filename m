From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.lambdasoup: use dune 2
Date: Sun, 06 Dec 2020 16:13:09 +0000
Message-ID: <106078.patch.c9dc9bfe4eb8@nixpkgs.nixlore.dev>
In-Reply-To: <106078@nixpkgs.nixlore.dev>
References: <106078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106078/commits/c9dc9bfe4eb867414b15c84abdc8a354d0d8ece0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lambdasoup/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/lambdasoup/default.nix b/pkgs/development/ocaml-modules/lambdasoup/default.nix
index f535ee78fef9..2a1ae3fb8a95 100644
--- a/pkgs/development/ocaml-modules/lambdasoup/default.nix
+++ b/pkgs/development/ocaml-modules/lambdasoup/default.nix
@@ -4,6 +4,8 @@ buildDunePackage rec {
   pname = "lambdasoup";
   version = "0.7.1";
 
+  useDune2 = true;
+
   src = fetchFromGitHub {
     owner = "aantron";
     repo = pname;
