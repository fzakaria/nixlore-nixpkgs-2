From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl: 2.2.4 -> 2.2.6
Date: Sun, 03 Jul 2022 23:21:04 +0000
Message-ID: <180059.patch.9081e31c8969@nixpkgs.nixlore.dev>
In-Reply-To: <180059@nixpkgs.nixlore.dev>
References: <180059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180059/commits/9081e31c89699fa8245b782eff6fe0a23763b62d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://www.sbcl.org/news.html#2.2.6
---
 pkgs/development/compilers/sbcl/2.2.6.nix | 4 ++++
 pkgs/top-level/all-packages.nix           | 3 ++-
 2 files changed, 6 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/sbcl/2.2.6.nix

diff --git a/pkgs/development/compilers/sbcl/2.2.6.nix b/pkgs/development/compilers/sbcl/2.2.6.nix
new file mode 100644
index 000000000000..1a81ab3821aa
--- /dev/null
+++ b/pkgs/development/compilers/sbcl/2.2.6.nix
@@ -0,0 +1,4 @@
+import ./common.nix {
+  version = "2.2.6";
+  sha256 = "18044dqx37mkipnrzs7jrp0cbnwp6snb5gi06a8zn9m8iy6088ry";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 432f56dd83c8..a0e00812e386 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14166,7 +14166,8 @@ with pkgs;
   sbcl_2_1_10 = callPackage ../development/compilers/sbcl/2.1.10.nix {};
   sbcl_2_1_11 = callPackage ../development/compilers/sbcl/2.1.11.nix {};
   sbcl_2_2_4 = callPackage ../development/compilers/sbcl/2.2.4.nix {};
-  sbcl = sbcl_2_2_4;
+  sbcl_2_2_6 = callPackage ../development/compilers/sbcl/2.2.6.nix {};
+  sbcl = sbcl_2_2_6;
 
   roswell = callPackage ../development/tools/roswell { };
 
