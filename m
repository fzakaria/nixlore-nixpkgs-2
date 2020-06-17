From: "kolaente" <k@knt.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] flutter dev 1.20.0-0.0pre -> 1.20.0-3.0-pre
Date: Wed, 17 Jun 2020 16:32:18 +0000
Message-ID: <90681.patch.f1e1588fa48c@nixpkgs.nixlore.dev>
In-Reply-To: <90681@nixpkgs.nixlore.dev>
References: <90681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90681/commits/f1e1588fa48c76e66adef85e64dfaae31a4fc6e8
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index 98ca1229db0e..3c8ece12470a 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -25,9 +25,9 @@ in {
   dev = mkFlutter rec {
     pname = "flutter-dev";
     channel = "dev";
-    version = "1.20.0-0.0.pre";
+    version = "1.20.0-3.0.pre";
     filename = "flutter_linux_${version}-${channel}.tar.xz";
-    sha256Hash = "1gjsvsw9wnfcip1hcm0dksgyp23jnvfl98gzj1dl1gyrqdrmj15b";
+    sha256Hash = "0pi5xmg8b863l07fzx7m7pdzh9gmpfsgva1sahx8a6nxkqdpgc50";
     patches = getPatches ./patches/beta;
   };
 }
