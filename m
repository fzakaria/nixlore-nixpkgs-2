From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turso-cli: 0.81.0 -> 0.82.0
Date: Wed, 06 Sep 2023 23:34:45 +0000
Message-ID: <253742.patch.53370b75c161@nixpkgs.nixlore.dev>
In-Reply-To: <253742@nixpkgs.nixlore.dev>
References: <253742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253742/commits/53370b75c1616c631cf72cd9d4426c2fbc906f68
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/turso-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/turso-cli/default.nix b/pkgs/development/tools/turso-cli/default.nix
index 2b9d622dedd0..e680ca3f5fec 100644
--- a/pkgs/development/tools/turso-cli/default.nix
+++ b/pkgs/development/tools/turso-cli/default.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule rec {
   pname = "turso-cli";
-  version = "0.81.0";
+  version = "0.82.0";
 
   src = fetchFromGitHub {
     owner = "tursodatabase";
     repo = "turso-cli";
     rev = "v${version}";
-    hash = "sha256-Ck1q3II/o7f+n0pdR5PzUXG2c6GZmQFeddofHzPTLlA=";
+    hash = "sha256-JFuD10EhR1/nmYPMnNsR/8PUR5ScvWyS+vhg7ZO5TpI=";
   };
 
   vendorHash = "sha256-Y/pg8+w6B1YQqaZ5wj8QZxiBHAG0Tf3Zec5WlVyA4eI=";
@@ -23,6 +23,6 @@ buildGoModule rec {
     description = "This is the command line interface (CLI) to Turso.";
     homepage = "https://turso.tech";
     license = licenses.mit;
-    maintainers = with maintainers; [zestsystem];
+    maintainers = with maintainers; [ zestsystem kashw2 ];
   };
 }
