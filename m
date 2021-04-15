From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/libraries/science/astronomy/wcslib/default.nix
Date: Thu, 15 Apr 2021 01:52:00 +0000
Message-ID: <119504.patch.eff69962885e@nixpkgs.nixlore.dev>
In-Reply-To: <119504@nixpkgs.nixlore.dev>
References: <119504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119504/commits/eff69962885ee3aa4dd167360e472ebe4f5f1f52
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/astronomy/wcslib/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/science/astronomy/wcslib/default.nix b/pkgs/development/libraries/science/astronomy/wcslib/default.nix
index b6dee0aae21c..da0ecb347f93 100644
--- a/pkgs/development/libraries/science/astronomy/wcslib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/wcslib/default.nix
@@ -12,7 +12,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ flex ];
 
   enableParallelBuilding = true;
-  
   outputs = [ "out" "man" ];
 
   meta = with lib; {
