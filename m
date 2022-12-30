From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hackgen-font: 2.7.1 -> 2.8.0
Date: Fri, 30 Dec 2022 02:03:50 +0000
Message-ID: <208303.patch.268024705f71@nixpkgs.nixlore.dev>
In-Reply-To: <208303@nixpkgs.nixlore.dev>
References: <208303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208303/commits/268024705f714e395591e1c48abcc86fa55d7171
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/hackgen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/hackgen/default.nix b/pkgs/data/fonts/hackgen/default.nix
index 5d87131c1028..b60ccb87fbb7 100644
--- a/pkgs/data/fonts/hackgen/default.nix
+++ b/pkgs/data/fonts/hackgen/default.nix
@@ -4,10 +4,10 @@
 
 fetchzip rec {
   pname = "hackgen-font";
-  version = "2.7.1";
+  version = "2.8.0";
 
   url = "https://github.com/yuru7/HackGen/releases/download/v${version}/HackGen_v${version}.zip";
-  sha256 = "sha256-UL6U/q2u1UUP31lp0tEnFjzkn6dn8AY6hk5hJhPsOAE=";
+  sha256 = "sha256-TLqns6ulovHRKoLHxxwKpj6SqfCq5UDVBf7gUASCGK4=";
   postFetch = ''
     install -Dm644 $out/*.ttf -t $out/share/fonts/hackgen
     shopt -s extglob dotglob
