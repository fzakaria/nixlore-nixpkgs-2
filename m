From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kops: 1.24.3 -> 1.24.5
Date: Mon, 20 Mar 2023 09:17:02 +0000
Message-ID: <222159.patch.1d28868d3da1@nixpkgs.nixlore.dev>
In-Reply-To: <222159@nixpkgs.nixlore.dev>
References: <222159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222159/commits/1d28868d3da1a15c4d750c13618083267a362440
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kops/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
index 264f293e4d9a..8d1f77bf6afe 100644
--- a/pkgs/applications/networking/cluster/kops/default.nix
+++ b/pkgs/applications/networking/cluster/kops/default.nix
@@ -50,8 +50,8 @@ rec {
   mkKops = generic;
 
   kops_1_24 = mkKops rec {
-    version = "1.24.3";
-    sha256 = "sha256-o84060P2aHTIm61lSkz2/GqzYd2NYk1zKgGdNaHlWfA=";
+    version = "1.24.5";
+    sha256 = "sha256-U5OSiU0t2gyvyNd07y68Fb+HaXp5wQN4t0CBPOOMd/M=";
     rev = "v${version}";
   };
 
