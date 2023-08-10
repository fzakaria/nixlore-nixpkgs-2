From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dt: clean up descriptions
Date: Thu, 10 Aug 2023 17:49:31 +0000
Message-ID: <248389.patch.ecc11bf18643@nixpkgs.nixlore.dev>
In-Reply-To: <248389@nixpkgs.nixlore.dev>
References: <248389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248389/commits/ecc11bf18643abadce12acefb3e7ebbaf9909e3f
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove trailing period in description, this seems to be accidently
  removed when rebasing
  https://nixos.org/manual/nixpkgs/unstable/#var-meta-description

- fix indentation in longDescription
---
 pkgs/tools/text/dt/default.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/text/dt/default.nix b/pkgs/tools/text/dt/default.nix
index 8b892f6126ea..dfe820a6f6cf 100644
--- a/pkgs/tools/text/dt/default.nix
+++ b/pkgs/tools/text/dt/default.nix
@@ -22,19 +22,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://dt.plumbing";
-    description = "Duct tape for your unix pipes.";
+    description = "Duct tape for your unix pipes";
     longDescription = ''
-       dt is a utility and programming language. The utility is intended for
-       ergonomic in-the-shell execution. The language is straightforward (in
-       the most literal sense) with a minimal syntax that allows for
-       high-level, higher-order programming.
+      dt is a utility and programming language. The utility is intended for
+      ergonomic in-the-shell execution. The language is straightforward (in
+      the most literal sense) with a minimal syntax that allows for
+      high-level, higher-order programming.
 
-       It's meant to supplement (not replace!) other tools like awk, sed,
-       xargs, and shell built-ins. Something like the Perl one-liners popular
-       yesteryear, but hopefully easier to read and reason through.
+      It's meant to supplement (not replace!) other tools like awk, sed,
+      xargs, and shell built-ins. Something like the Perl one-liners popular
+      yesteryear, but hopefully easier to read and reason through.
 
-       In short, dt is intended to be generally useful, with zero pretense of
-       elegance.
+      In short, dt is intended to be generally useful, with zero pretense of
+      elegance.
     '';
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ booniepepper ];
