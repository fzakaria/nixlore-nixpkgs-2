From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] goldendict-ng: set mainProgram
Date: Thu, 14 Sep 2023 10:06:23 +0000
Message-ID: <255089.patch.4fffd6a516c6@nixpkgs.nixlore.dev>
In-Reply-To: <255089@nixpkgs.nixlore.dev>
References: <255089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255089/commits/4fffd6a516c6138db9c78d23052ed303ed13d283
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/goldendict-ng/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/goldendict-ng/default.nix b/pkgs/applications/misc/goldendict-ng/default.nix
index af28fb5292c1..c4d1a7e2b35c 100644
--- a/pkgs/applications/misc/goldendict-ng/default.nix
+++ b/pkgs/applications/misc/goldendict-ng/default.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://xiaoyifang.github.io/goldendict-ng/";
     description = "Advanced multi-dictionary lookup program.";
     platforms = platforms.linux;
+    mainProgram = "goldendict";
     maintainers = with maintainers; [ slbtty ];
     license = licenses.gpl3Plus;
   };
