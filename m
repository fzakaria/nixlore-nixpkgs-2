From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grepm: deprecate phases
Date: Wed, 14 Jul 2021 12:10:37 +0000
Message-ID: <130168.patch.7ea063833836@nixpkgs.nixlore.dev>
In-Reply-To: <130168@nixpkgs.nixlore.dev>
References: <130168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130168/commits/7ea0638338362332aa529944690daa2988d79f8a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/search/grepm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/search/grepm/default.nix b/pkgs/applications/search/grepm/default.nix
index 1225f036a498..7a3210459d1b 100644
--- a/pkgs/applications/search/grepm/default.nix
+++ b/pkgs/applications/search/grepm/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation {
     sha256 = "0ppprhfw06779hz1b10qvq62gsw73shccsav982dyi6xmqb6jqji";
   };
 
-  phases = [ "installPhase" ];
+  dontUnpack = true;
 
   buildInputs = [ perlPackages.grepmail mutt ];
 
