From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl: 2.2.6 -> 2.2.8
Date: Wed, 24 Aug 2022 07:25:05 +0000
Message-ID: <188131.patch.52e1d32e0619@nixpkgs.nixlore.dev>
In-Reply-To: <188131@nixpkgs.nixlore.dev>
References: <188131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188131/commits/52e1d32e061950d5e5e6d0c45d605bc0a7b6d4e0
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/2.2.8.nix | 4 ++++
 pkgs/top-level/all-packages.nix           | 3 ++-
 2 files changed, 6 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/sbcl/2.2.8.nix

diff --git a/pkgs/development/compilers/sbcl/2.2.8.nix b/pkgs/development/compilers/sbcl/2.2.8.nix
new file mode 100644
index 000000000000..6e5d4c5a904b
--- /dev/null
+++ b/pkgs/development/compilers/sbcl/2.2.8.nix
@@ -0,0 +1,4 @@
+import ./common.nix {
+  version = "2.2.8";
+  sha256 = "sha256-mS/MK1MZAQ91h83CKUsIilldbAmC/xlbVlrfr0t9ew4=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c9f080bb5ba..92e3d329fa16 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14548,7 +14548,8 @@ with pkgs;
   sbcl_2_1_11 = callPackage ../development/compilers/sbcl/2.1.11.nix {};
   sbcl_2_2_4 = callPackage ../development/compilers/sbcl/2.2.4.nix {};
   sbcl_2_2_6 = callPackage ../development/compilers/sbcl/2.2.6.nix {};
-  sbcl = sbcl_2_2_6;
+  sbcl_2_2_8 = callPackage ../development/compilers/sbcl/2.2.8.nix {};
+  sbcl = sbcl_2_2_8;
 
   roswell = callPackage ../development/tools/roswell { };
 
