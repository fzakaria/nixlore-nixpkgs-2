From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/data/icons/papirus-nord/default.nix
Date: Sat, 20 May 2023 07:45:40 +0000
Message-ID: <232965.patch.577c15ace894@nixpkgs.nixlore.dev>
In-Reply-To: <232965@nixpkgs.nixlore.dev>
References: <232965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232965/commits/577c15ace894e82d7efe58da9c0a456c074d11ab
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/papirus-nord/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/icons/papirus-nord/default.nix b/pkgs/data/icons/papirus-nord/default.nix
index 0ab41f6f2030..178b1ba3470a 100644
--- a/pkgs/data/icons/papirus-nord/default.nix
+++ b/pkgs/data/icons/papirus-nord/default.nix
@@ -34,10 +34,8 @@ let
 in
 lib.checkListOfEnum "${pname}: accent colors" validAccents [ accent ]
 
-stdenvNoCC.mkDerivation
-{
-  inherit pname;
-  inherit version;
+stdenvNoCC.mkDerivation {
+  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "adapta-projects";
