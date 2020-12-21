From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-analyzer: 2020-11-09 -> 2020-12-21
Date: Mon, 21 Dec 2020 21:20:28 +0000
Message-ID: <107347.patch.be3bf0508528@nixpkgs.nixlore.dev>
In-Reply-To: <107347@nixpkgs.nixlore.dev>
References: <107347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107347/commits/be3bf05085282c6edf0826218fa7a32944a8985c
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/rust-analyzer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
index a398b7e504df..89c6d1c56a59 100644
--- a/pkgs/development/tools/rust/rust-analyzer/default.nix
+++ b/pkgs/development/tools/rust/rust-analyzer/default.nix
@@ -2,10 +2,10 @@
 
 {
   rust-analyzer-unwrapped = callPackage ./generic.nix rec {
-    rev = "2020-11-09";
+    rev = "2020-12-21";
     version = "unstable-${rev}";
-    sha256 = "sha256-SX9dvx2JtYZBxA3+dHQKX/jrjbAMy37/SAybDjlYcSs=";
-    cargoSha256 = "sha256-+td+wMmI+MyGz9oPC+SPO2TmAV0+3lOORNY7xf6s3vI=";
+    sha256 = "sha256:0yz4mc6vbqrgnziscziy2z0241zmx5kzsiy4hhw5p70hvmb5nm9h";
+    cargoSha256 = "sha256:1mqd0i397nwcdhm21rv4w38n3mqrz0cvwk89vmhi8mwv37pqsnxx";
   };
 
   rust-analyzer = callPackage ./wrapper.nix {} {
