From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/quickemu/default.nix
Date: Fri, 29 Jul 2022 11:02:00 +0000
Message-ID: <183631.patch.34d32cf3227b@nixpkgs.nixlore.dev>
In-Reply-To: <183631@nixpkgs.nixlore.dev>
References: <183631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183631/commits/34d32cf3227bc515acede9bcdba9a890e5b4e8c2
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/quickemu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
index de108077dfd2..aaffcbc23f04 100644
--- a/pkgs/development/quickemu/default.nix
+++ b/pkgs/development/quickemu/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     owner = "quickemu-project";
     repo = "quickemu";
     rev = version;
-    sha256="sha256-vzgCPpr0ThDXOkvaOcbyvNkJvvoFpDnx68f1Y8sWUcc=";
+    sha256 = "sha256-vzgCPpr0ThDXOkvaOcbyvNkJvvoFpDnx68f1Y8sWUcc=";
   };
 
   patches = [
