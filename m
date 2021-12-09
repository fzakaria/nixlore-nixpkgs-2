From: "Arijit Basu" <sayanarijit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xplr 0.15.2 -> 0.16.4
Date: Thu, 09 Dec 2021 15:50:27 +0000
Message-ID: <149875.patch.303d2418c684@nixpkgs.nixlore.dev>
In-Reply-To: <149875@nixpkgs.nixlore.dev>
References: <149875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149875/commits/303d2418c6847d4776b2bf09450de26dee0dfb39
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xplr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/xplr/default.nix b/pkgs/applications/misc/xplr/default.nix
index 856f48437f51..00b52a0e16cc 100644
--- a/pkgs/applications/misc/xplr/default.nix
+++ b/pkgs/applications/misc/xplr/default.nix
@@ -2,18 +2,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "xplr";
-  version = "0.15.2";
+  version = "0.16.4";
 
   src = fetchFromGitHub {
     owner = "sayanarijit";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1znb6n9xbzbi9sif76xlwnqrzkh50g9yz6k36m0hm5iacd1fapab";
+    sha256 = "1hfx3jac7jr9w1s8i0v3w1amjip1jafrjsv4cxa5piqqjx751v5i";
   };
 
   buildInputs = lib.optional stdenv.isDarwin libiconv;
 
-  cargoSha256 = "0gbhkpha02ymr861av0fmyz6h007ajwkqcajq8hrnfzjk8rii47m";
+  cargoSha256 = "0s905wnb9r0nxwakdcs8j0f32mkbdwiabb8qa4fz9y3rawj00pkh";
 
   meta = with lib; {
     description = "A hackable, minimal, fast TUI file explorer";
