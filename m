From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] haskellPackages: add myself as maintainer for a few pkgs
Date: Fri, 12 Feb 2021 19:40:28 +0000
Message-ID: <112936.patch.ac462c555a5c@nixpkgs.nixlore.dev>
In-Reply-To: <112936@nixpkgs.nixlore.dev>
References: <112936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112936/commits/ac462c555a5cb92b94d2bfe5dd8d78bf829019a3
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages I maintain already and additionally some packages I have
experience with, so I should be able to help fixing stuff related to
them.
---
 .../haskell-modules/configuration-hackage2nix.yaml  | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index ad405c1fa6b3..f017ac820aba 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2820,6 +2820,19 @@ package-maintainers:
     - finite-typelits
     - pulse-simple
     - simple-affine-space
+  sternenseemann:
+    # also maintain upstream package
+    - spacecookie
+    - gopher-proxy
+    # other packages I can help out for
+    - systemd
+    - fast-logger
+    - Euterpea2
+    - utc
+    - socket
+    - gitit
+    - yarn-lock
+    - yarn2nix
 
 unsupported-platforms:
   alsa-mixer:                                   [ x86_64-darwin ]
