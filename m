From: "kolaente" <k@knt.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] flutter beta 1.19.0-4.1pre -> 1.19.0-4.3-pre
Date: Wed, 17 Jun 2020 16:32:17 +0000
Message-ID: <90681.patch.85c1ae0fc051@nixpkgs.nixlore.dev>
In-Reply-To: <90681@nixpkgs.nixlore.dev>
References: <90681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90681/commits/85c1ae0fc051834009852a5ec2d62975846afc0b
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index 0377954b243c..98ca1229db0e 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -17,9 +17,9 @@ in {
   beta = mkFlutter rec {
     pname = "flutter-beta";
     channel = "beta";
-    version = "1.19.0-4.1.pre";
+    version = "1.19.0-4.3.pre";
     filename = "flutter_linux_${version}-${channel}.tar.xz";
-    sha256Hash = "002aprwjx7wd79dy6rb61knddb8n23gwa5z8a9dydv0igjw50r32";
+    sha256Hash = "1hlkvvcfy53g69qnqq29izh5c0ylmx4w9m5kb78x97yld6jzf37p";
     patches = getPatches ./patches/beta;
   };
   dev = mkFlutter rec {
