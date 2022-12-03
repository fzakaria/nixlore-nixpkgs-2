From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] alphabetic sort
Date: Sat, 03 Dec 2022 07:22:25 +0000
Message-ID: <204244.patch.5fb0980139b8@nixpkgs.nixlore.dev>
In-Reply-To: <204244@nixpkgs.nixlore.dev>
References: <204244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204244/commits/5fb0980139b88483ab2d991346b2597cf65345ca
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Colin Arnott <github@urandom.co.uk>
---
 pkgs/development/tools/coder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
index e80fd5d3518d..d478abca31c9 100644
--- a/pkgs/development/tools/coder/default.nix
+++ b/pkgs/development/tools/coder/default.nix
@@ -32,6 +32,6 @@ buildGoModule rec {
     description = "Coder provisions software development environments via Terraform on Linux, macOS, Windows, X86, ARM, and of course, Kubernetes.";
     homepage = "https://coder.com";
     license = licenses.agpl3;
-    maintainers = with maintainers; [ urandom ghuntley ];
+    maintainers = with maintainers; [ ghuntley urandom ];
   };
 }
