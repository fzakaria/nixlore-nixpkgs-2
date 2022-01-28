From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/editors/poke/default.nix
Date: Fri, 28 Jan 2022 08:27:42 +0000
Message-ID: <157108.patch.4faffdd2779d@nixpkgs.nixlore.dev>
In-Reply-To: <157108@nixpkgs.nixlore.dev>
References: <157108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157108/commits/4faffdd2779ddcc0dab73f3ee05c49f20f26d9c9
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/editors/poke/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
index 4e0d0ccc7e2b..31c43fb19a3a 100644
--- a/pkgs/applications/editors/poke/default.nix
+++ b/pkgs/applications/editors/poke/default.nix
@@ -76,7 +76,7 @@ in stdenv.mkDerivation rec {
       set -eu -o pipefail
 
       # Expect the text in format of '<a href="...">poke 2.0</a>'
-      new_version="$(curl -s http://www.jemarch.net/poke |
+      new_version="$(curl -s https://www.jemarch.net/poke |
           pcregrep -o1 '>poke ([0-9.]+)</a>')"
       update-source-version ${pname} "$new_version"
     '';
