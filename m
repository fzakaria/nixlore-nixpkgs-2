From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/libraries/science/astronomy/wcslib/default.nix
Date: Thu, 15 Apr 2021 01:52:01 +0000
Message-ID: <119504.patch.1fe8564db892@nixpkgs.nixlore.dev>
In-Reply-To: <119504@nixpkgs.nixlore.dev>
References: <119504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119504/commits/1fe8564db8924922655595a4a52419141930ba67
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/astronomy/wcslib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/science/astronomy/wcslib/default.nix b/pkgs/development/libraries/science/astronomy/wcslib/default.nix
index da0ecb347f93..58c2744605a2 100644
--- a/pkgs/development/libraries/science/astronomy/wcslib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/wcslib/default.nix
@@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ flex ];
 
   enableParallelBuilding = true;
+
   outputs = [ "out" "man" ];
 
   meta = with lib; {
