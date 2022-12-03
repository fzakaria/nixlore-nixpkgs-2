From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] coder: v0.12.5 -> v0.13.1
Date: Sat, 03 Dec 2022 07:22:23 +0000
Message-ID: <204244.patch.209798565c60@nixpkgs.nixlore.dev>
In-Reply-To: <204244@nixpkgs.nixlore.dev>
References: <204244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204244/commits/209798565c60313b194d770822cd1c0703bfa2f2
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/coder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
index 080e73ab2687..cdd5cb5a7926 100644
--- a/pkgs/development/tools/coder/default.nix
+++ b/pkgs/development/tools/coder/default.nix
@@ -5,7 +5,7 @@
 }:
 buildGoModule rec {
   pname = "coder";
-  version = "0.12.5";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = pname;
@@ -32,6 +32,6 @@ buildGoModule rec {
     description = "Remote development environments on your infrastructure provisioned with Terraform";
     homepage = "https://coder.com";
     license = licenses.agpl3;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = with maintainers; [ urandom ghuntley ];
   };
 }
