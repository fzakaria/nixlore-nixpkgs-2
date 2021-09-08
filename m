From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl_2_1_8: init at 2.1.8
Date: Wed, 08 Sep 2021 15:07:54 +0000
Message-ID: <137110.patch.05020744fbe4@nixpkgs.nixlore.dev>
In-Reply-To: <137110@nixpkgs.nixlore.dev>
References: <137110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137110/commits/05020744fbe44b7984c596190808c5a41280ba28
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/2.1.8.nix | 4 ++++
 pkgs/top-level/all-packages.nix           | 1 +
 2 files changed, 5 insertions(+)
 create mode 100644 pkgs/development/compilers/sbcl/2.1.8.nix

diff --git a/pkgs/development/compilers/sbcl/2.1.8.nix b/pkgs/development/compilers/sbcl/2.1.8.nix
new file mode 100644
index 000000000000..3c450f1ba196
--- /dev/null
+++ b/pkgs/development/compilers/sbcl/2.1.8.nix
@@ -0,0 +1,4 @@
+import ./common.nix {
+  version = "2.1.8";
+  sha256 = "0ijmw8adyf6fgaq4ixdj9v5lfg3cs9wyxhb96wxhfld0rjpppsm3";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 618ec5cdddae..a8fd2ed3b936 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12372,6 +12372,7 @@ with pkgs;
   sbcl_2_0_9 = callPackage ../development/compilers/sbcl/2.0.9.nix {};
   sbcl_2_1_1 = callPackage ../development/compilers/sbcl/2.1.1.nix {};
   sbcl_2_1_2 = callPackage ../development/compilers/sbcl/2.1.2.nix {};
+  sbcl_2_1_8 = callPackage ../development/compilers/sbcl/2.1.8.nix {};
   sbcl = sbcl_2_1_2;
 
   roswell = callPackage ../development/tools/roswell/default.nix { };
