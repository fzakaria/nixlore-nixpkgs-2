From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <k@galkowski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/31] lisp-modules: fix typos
Date: Tue, 28 Feb 2023 20:03:01 +0000
Message-ID: <218870.patch.bf643838f356@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870/commits/bf643838f356cb6dcccda204f02bbcd0eb8bd01a
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/nix-cl.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lisp-modules/nix-cl.nix b/pkgs/development/lisp-modules/nix-cl.nix
index d1a70bf5c8e3..1716862a602d 100644
--- a/pkgs/development/lisp-modules/nix-cl.nix
+++ b/pkgs/development/lisp-modules/nix-cl.nix
@@ -112,7 +112,7 @@ let
       # Derivation containing the CL implementation package
       pkg,
 
-      # Name of the Lisp exectable
+      # Name of the Lisp executable
       program ? pkg.pname,
 
       # General flags to the Lisp executable
@@ -133,7 +133,7 @@ let
       # installPhase. This prevents asdf from referring to uncompiled
       # systems on run time.
       #
-      # Also useful when the pname is differrent than the system name,
+      # Also useful when the pname is different than the system name,
       # such as when using reverse domain naming.
       systems ? [ pname ],
 
