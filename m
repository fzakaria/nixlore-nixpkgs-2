From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/data/fonts/intel-one-mono/default.nix
Date: Fri, 28 Jul 2023 15:31:48 +0000
Message-ID: <245896.patch.798e773bd362@nixpkgs.nixlore.dev>
In-Reply-To: <245896@nixpkgs.nixlore.dev>
References: <245896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245896/commits/798e773bd3629f8a6d201f7b931756770a1a1a03
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 89a924d1659e180e60041952b7364ca11fee58bd)
---
 pkgs/data/fonts/intel-one-mono/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
index 4b85a5ef8892..c7e5ab5ae29a 100644
--- a/pkgs/data/fonts/intel-one-mono/default.nix
+++ b/pkgs/data/fonts/intel-one-mono/default.nix
@@ -15,9 +15,6 @@ stdenvNoCC.mkDerivation rec {
     })
   ];
 
-  # Multiple packages are download in srcs folder
-  # -> need to specify where the unpack phase will `cd` into
-  # use the `srcs` folder as the Root of the unpack phase
   sourceRoot = ".";
 
   nativeBuildInputs = [
