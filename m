From: =?utf-8?q?=E5=B1=B1=E4=B8=8B?= <hello@yamashit.ax>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flamegraph: copy php and python files
Date: Thu, 13 Apr 2023 08:33:35 +0000
Message-ID: <225984.patch.a52453b05a59@nixpkgs.nixlore.dev>
In-Reply-To: <225984@nixpkgs.nixlore.dev>
References: <225984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225984/commits/a52453b05a599e08c5ae08a3cd01fa354a3db393
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/flamegraph/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/flamegraph/default.nix b/pkgs/development/tools/flamegraph/default.nix
index 3a64d741de5c..3f344b182bda 100644
--- a/pkgs/development/tools/flamegraph/default.nix
+++ b/pkgs/development/tools/flamegraph/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     mkdir -p $out/bin
-    for x in $src/*.pl $src/*.awk $src/dev/*.pl $src/dev/*.d; do
+    for x in $src/*.pl $src/*.awk $src/*.py $src/*.php $src/dev/*.pl $src/dev/*.d; do
       cp $x $out/bin
     done
 
