From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/libraries/science/astronomy/wcslib/default.nix
Date: Thu, 15 Apr 2021 01:51:59 +0000
Message-ID: <119504.patch.2ef637be6237@nixpkgs.nixlore.dev>
In-Reply-To: <119504@nixpkgs.nixlore.dev>
References: <119504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119504/commits/2ef637be623716485a30e2fc049f015727394cfe
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/astronomy/wcslib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/science/astronomy/wcslib/default.nix b/pkgs/development/libraries/science/astronomy/wcslib/default.nix
index 55f04ee81140..b6dee0aae21c 100644
--- a/pkgs/development/libraries/science/astronomy/wcslib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/wcslib/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ flex ];
 
   enableParallelBuilding = true;
+  
+  outputs = [ "out" "man" ];
 
   meta = with lib; {
     homepage = "https://www.atnf.csiro.au/people/mcalabre/WCS/";
