From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/development/tools/coder/default.nix
Date: Sat, 03 Dec 2022 07:22:24 +0000
Message-ID: <204244.patch.ac2abf497f1e@nixpkgs.nixlore.dev>
In-Reply-To: <204244@nixpkgs.nixlore.dev>
References: <204244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204244/commits/ac2abf497f1e0ad323ccb55a1ad967c5d8ad03f8
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/coder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
index cdd5cb5a7926..e80fd5d3518d 100644
--- a/pkgs/development/tools/coder/default.nix
+++ b/pkgs/development/tools/coder/default.nix
@@ -29,7 +29,7 @@ buildGoModule rec {
   '';
 
   meta = with lib; {
-    description = "Remote development environments on your infrastructure provisioned with Terraform";
+    description = "Coder provisions software development environments via Terraform on Linux, macOS, Windows, X86, ARM, and of course, Kubernetes.";
     homepage = "https://coder.com";
     license = licenses.agpl3;
     maintainers = with maintainers; [ urandom ghuntley ];
