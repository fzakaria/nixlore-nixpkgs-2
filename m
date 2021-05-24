From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/plocate/default.nix
Date: Mon, 24 May 2021 13:55:18 +0000
Message-ID: <124259.patch.6655bcb53ad8@nixpkgs.nixlore.dev>
In-Reply-To: <124259@nixpkgs.nixlore.dev>
References: <124259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124259/commits/6655bcb53ad80db7c53ab25e3875a49eac4c9522
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/misc/plocate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/plocate/default.nix b/pkgs/tools/misc/plocate/default.nix
index d5806d420712..faff84e52fa6 100644
--- a/pkgs/tools/misc/plocate/default.nix
+++ b/pkgs/tools/misc/plocate/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   version = "1.1.7";
 
   src = fetchgit {
-    url = "http://git.sesse.net/plocate";
+    url = "https://git.sesse.net/plocate";
     rev = version;
     sha256 = "sha256-5Ie4qgiKUoI9Kma6YvjXirvBbpbKVuaMSSAZa36zN3M=";
   };
