From: "Giulio De Pasquale" <depasquale+git@giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Fix whitespace
Date: Sat, 02 Apr 2022 16:31:43 +0000
Message-ID: <166947.patch.904add875b75@nixpkgs.nixlore.dev>
In-Reply-To: <166947@nixpkgs.nixlore.dev>
References: <166947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166947/commits/904add875b7594078fd149c4b2c69d33151a674e
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/multi.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/multi.nix b/pkgs/development/libraries/glibc/multi.nix
index 351ee68cd424..93d410aded87 100644
--- a/pkgs/development/libraries/glibc/multi.nix
+++ b/pkgs/development/libraries/glibc/multi.nix
@@ -20,8 +20,8 @@ runCommand "${nameVersion.name}-multi-${nameVersion.version}"
     "clang" = ''
       ln -s '${glibc64.out}/lib' "$out/lib/x86_64-unknown-linux-gnu"
       ln -s '${glibc32.out}/lib' "$out/lib/i686-unknown-linux-gnu"
-      
-      # expose linkers  
+
+      # expose linkers
       mkdir $out/lib/32
       ln -s ${glibc64.out}/lib/ld-linux* $out/lib
       ln -s ${glibc32.out}/lib/ld-linux* $out/lib/32
