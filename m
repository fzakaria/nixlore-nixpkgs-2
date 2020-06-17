From: "kolaente" <k@knt.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] flutter stable 1.17.3 -> 1.17.5
Date: Wed, 17 Jun 2020 16:32:16 +0000
Message-ID: <90681.patch.ed596a2069b6@nixpkgs.nixlore.dev>
In-Reply-To: <90681@nixpkgs.nixlore.dev>
References: <90681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90681/commits/ed596a2069b60a2dfc2fd43a7129f579e91ae951
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index b1c5a0a2510a..0377954b243c 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -9,9 +9,9 @@ in {
   stable = mkFlutter rec {
     pname = "flutter";
     channel = "stable";
-    version = "1.17.3";
+    version = "1.17.5";
     filename = "flutter_linux_${version}-${channel}.tar.xz";
-    sha256Hash = "16ymnphah0xqf9vn44syznmr66xbkdh4y75ynk7nr8aisrcdd81z";
+    sha256Hash = "0kapja3nh7dfhjbn2np02wghijrjnpzsv4hz10fj54hs8hdx19di";
     patches = getPatches ./patches/stable;
   };
   beta = mkFlutter rec {
