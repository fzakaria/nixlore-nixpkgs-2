From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/top-level/all-packages.nix
Date: Fri, 05 Mar 2021 22:39:53 +0000
Message-ID: <115214.patch.d68716252545@nixpkgs.nixlore.dev>
In-Reply-To: <115214@nixpkgs.nixlore.dev>
References: <115214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115214/commits/d687162525459d351e520e2f9e5303c541889769
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3012143c1c8a..5eea7494a964 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2337,7 +2337,7 @@ in
 
   fsmon = callPackage ../tools/misc/fsmon { };
 
-  fst = callPackage ../tools/text/fst {};
+  fst = callPackage ../tools/text/fst { };
 
   fsql = callPackage ../tools/misc/fsql { };
 
