From: "Ate Eskola" <ajieskola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dmd: 2.100.2 -> 2.101.2
Date: Thu, 23 Mar 2023 19:55:57 +0000
Message-ID: <222783.patch.da91c6703e27@nixpkgs.nixlore.dev>
In-Reply-To: <222783@nixpkgs.nixlore.dev>
References: <222783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222783/commits/da91c6703e271e5d01364c3dd87fd55bd6abbbbf
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dmd/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
index 35cb0759c5e1..eb1b90b68cca 100644
--- a/pkgs/development/compilers/dmd/default.nix
+++ b/pkgs/development/compilers/dmd/default.nix
@@ -1,6 +1,5 @@
 import ./generic.nix {
-  version = "2.100.2";
-  dmdSha256 = "sha256-o4+G3ARXIGObYHtHooYZKr+Al6kHpiwpMIog3i4BlDM=";
-  druntimeSha256 = "sha256-qXvY1ECN4mPwOGgOE1FWwvxoRvlSww3tGLWgBdhzAKo=";
-  phobosSha256 = "sha256-kTHRaAKG7cAGb4IE/NGHWaZ8t7ZceKj03l6E8wLzJzs=";
+  version = "2.101.2";
+  dmdSha256 = "sha256-qxhDb8CD3ou+eQLiVnR9K1/FYEv2HhSNtapV9VXtS5w=";
+  phobosSha256 = "sha256-XKpTm/GdaRY8TTjWQ2h2jbUlSZZ7VRP6MyLJyDUjKiE=";
 }
