From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages: add myself as maintainer for a few pkgs
Date: Tue, 16 Feb 2021 16:39:35 +0000
Message-ID: <113322.patch.969a9708f610@nixpkgs.nixlore.dev>
In-Reply-To: <113322@nixpkgs.nixlore.dev>
References: <113322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113322/commits/969a9708f610731d984899f96fa6073c10c50fb2
X-GitHub-Login: sternenseemann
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
index c0a3379a9e15..785958d34987 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2808,6 +2808,19 @@ package-maintainers:
     - zre
   utdemir:
     - nix-tree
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
