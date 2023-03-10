From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] geekbench_5: add meta.mainProgram
Date: Fri, 10 Mar 2023 21:14:29 +0000
Message-ID: <220554.patch.15ea67e7fae6@nixpkgs.nixlore.dev>
In-Reply-To: <220554@nixpkgs.nixlore.dev>
References: <220554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220554/commits/15ea67e7fae6c026957bd78a12b652eca5a00887
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/geekbench/5.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/geekbench/5.nix b/pkgs/tools/misc/geekbench/5.nix
index 964bec1c0f87..1fc28f8c0216 100644
--- a/pkgs/tools/misc/geekbench/5.nix
+++ b/pkgs/tools/misc/geekbench/5.nix
@@ -47,5 +47,6 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     maintainers = [ maintainers.michalrus ];
     platforms = [ "x86_64-linux" ];
+    mainProgram = "geekbench5";
   };
 }
