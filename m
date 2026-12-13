From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.nix_2_36: 2.36.0 -> 2.36.1
Date: Sun, 13 Dec 2026 22:45:38 +0000
Message-ID: <602101.patch.34c6d967fda0@nixpkgs.nixlore.dev>
In-Reply-To: <602101@nixpkgs.nixlore.dev>
References: <602101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602101/commits/34c6d967fda0c2bfb316e4a830d89aa5cf058410
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the release notes in https://hydra.nixos.org/build/357405014/download/4/manual/release-notes/rl-2.36.html.
---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index b8deee2d730b..e1bd564d9a9a 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -207,14 +207,14 @@ lib.makeExtensible (
 
       nixComponents_2_36 =
         (nixDependencies.callPackage ./modular/packages.nix rec {
-          version = "2.36.0";
+          version = "2.36.1";
           inherit teams;
           otherSplices = generateSplicesForNixComponents "nixComponents_2_36";
           src = removeFunctionalTests commonDisabledTests (fetchFromGitHub {
             owner = "NixOS";
             repo = "nix";
             tag = version;
-            hash = "sha256-dAZ9r19Uly7v21BFV4oZvHo3cLCXIRlkDCzVhQJ+M+A=";
+            hash = "sha256-CjvipPJ0aDtROtG9A9M/hKnP13+ZJCgei31KsIwUMN4=";
           });
         }).appendPatches
           [ ];
