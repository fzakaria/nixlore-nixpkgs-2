From: "Aroun" <login@b-vo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] gnutar
Date: Sat, 01 Apr 2023 05:00:37 +0000
Message-ID: <224169.patch.be906d89accc@nixpkgs.nixlore.dev>
In-Reply-To: <224169@nixpkgs.nixlore.dev>
References: <224169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224169/commits/be906d89acccc3abce52063e621ae81dcf0be63b
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/science/logic/anylogic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/anylogic/default.nix b/pkgs/applications/science/logic/anylogic/default.nix
index 5bc579f90cd2..b3a76fa15a0e 100644
--- a/pkgs/applications/science/logic/anylogic/default.nix
+++ b/pkgs/applications/science/logic/anylogic/default.nix
@@ -25,7 +25,7 @@ in
       sha256 = "0n372fq6q1pr0y3qxwdf5xxx9phmlyrjjgji861qilrqdg4cmzcp";
     };
 
-    nativeBuildInputs = [copyDesktopItems gnutar];
+    nativeBuildInputs = [ copyDesktopItems ];
     buildInputs = [steam-run];
 
     unpackPhase = ":";
