From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/32] hackage2nix: update list of broken builds to avoid evaluation errors
Date: Sat, 02 Jan 2021 19:22:58 +0000
Message-ID: <108252.patch.9aad7ef67a8a@nixpkgs.nixlore.dev>
In-Reply-To: <108252@nixpkgs.nixlore.dev>
References: <108252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108252/commits/9aad7ef67a8aa2bec9a1b1b7c29ba87b006c44e5
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @sorki for broken update-nix-fetchgit package.
---
 .../haskell-modules/configuration-hackage2nix.yaml         | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index e95cbec143f4..26db3c0fa2b4 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -3791,6 +3791,7 @@ broken-packages:
   - cache-polysemy
   - cached
   - caching
+  - caching-vault
   - cacophony
   - cafeteria-prelude
   - caffegraph
@@ -6445,6 +6446,7 @@ broken-packages:
   - hmt-diagrams
   - hmumps
   - hnetcdf
+  - hnix
   - hnix-store-remote
   - HNM
   - hnormalise
@@ -6454,6 +6456,7 @@ broken-packages:
   - hobbes
   - hobbits
   - hocilib
+  - hocker
   - hodatime
   - HODE
   - hoe
@@ -9018,6 +9021,7 @@ broken-packages:
   - protocol-buffers-descriptor-fork
   - protocol-buffers-fork
   - protolude-lifted
+  - proton
   - proton-haskell
   - prototype
   - prove-everywhere-server
@@ -9846,6 +9850,8 @@ broken-packages:
   - showdown
   - Shpadoinkle-backend-pardiff
   - Shpadoinkle-backend-static
+  - Shpadoinkle-developer-tools
+  - Shpadoinkle-disembodied
   - Shpadoinkle-examples
   - Shpadoinkle-html
   - Shpadoinkle-router
@@ -10335,6 +10341,7 @@ broken-packages:
   - svg2q
   - svgcairo
   - SVGFonts
+  - svgone
   - svgutils
   - svm-light-utils
   - svm-simple
