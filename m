From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/compilers/vlang/default.nix
Date: Mon, 28 Jun 2021 16:50:00 +0000
Message-ID: <128527.patch.f713f6cb0572@nixpkgs.nixlore.dev>
In-Reply-To: <128527@nixpkgs.nixlore.dev>
References: <128527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128527/commits/f713f6cb05728cd5ada7d56b3a4690363d899978
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vlang/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
index 0193fc2497f3..1535411149d6 100644
--- a/pkgs/development/compilers/vlang/default.nix
+++ b/pkgs/development/compilers/vlang/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     "VC=${vc}"
     # vlang seems to want to write to $HOME/.vmodules , so lets give
     # it a writable HOME
-    "HOME=/tmp"
+    "HOME=$TMPDIR"
   ];
 
   installPhase = ''
