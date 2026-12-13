From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] proton-ge-bin: GE-Proton11-16 -> GE-Proton11-17
Date: Sun, 13 Dec 2026 23:21:55 +0000
Message-ID: <602115.patch.2ce59a09d512@nixpkgs.nixlore.dev>
In-Reply-To: <602115@nixpkgs.nixlore.dev>
References: <602115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602115/commits/2ce59a09d512bec5a258ede0c89b142ea97a8ab2
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a7141ec589cd0f6f624b3e7ef9e7954e9c2b0489)
---
 pkgs/by-name/pr/proton-ge-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
index f961dd1d86db..844300b0b225 100644
--- a/pkgs/by-name/pr/proton-ge-bin/package.nix
+++ b/pkgs/by-name/pr/proton-ge-bin/package.nix
@@ -15,21 +15,21 @@ mkProtonBinDerivation (finalAttrs: {
   steamDisplayName = "GE-Proton";
 
   pname = "proton-ge-bin";
-  version = "GE-Proton11-16";
+  version = "GE-Proton11-17";
 
   variants = {
     "x86_64-linux" = {
       toolName = "${finalAttrs.version}-x86_64";
       src = fetchzip {
         url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.gz";
-        hash = "sha256-AIv3wdmorDzC0usW8A2slIDKfGvUGHWm1w0TmFEudWo=";
+        hash = "sha256-dZQ1aV2tC5OD0Z/6HrctckTeWTXYP1h3fPy2Hhj1IzE=";
       };
     };
     "aarch64-linux" = {
       toolName = "${finalAttrs.version}-aarch64";
       src = fetchzip {
         url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-aarch64.tar.gz";
-        hash = "sha256-JLr6mfyq0JWr/eWZiEy+mEOjHbwwI2hlUvM2mLJRzis=";
+        hash = "sha256-mSGat9Mamh6yrWdBmZy3gdpi+aZNwHv8FgyFvJ9glX8=";
       };
     };
   };
