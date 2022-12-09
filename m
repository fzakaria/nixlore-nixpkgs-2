From: "Jason Miller" <jcmiller@pdtpartners.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] doc link added to flags
Date: Fri, 09 Dec 2022 18:44:25 +0000
Message-ID: <205351.patch.afa79fafe074@nixpkgs.nixlore.dev>
In-Reply-To: <205351@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351/commits/afa79fafe0748f685a42ee97e821ff8ffcbe17d8
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cudatoolkit/flags.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
index 190d72d67d17..24f653ded29b 100644
--- a/pkgs/development/compilers/cudatoolkit/flags.nix
+++ b/pkgs/development/compilers/cudatoolkit/flags.nix
@@ -4,6 +4,15 @@
 }:
 let
 
+  # Flags are determined based on your CUDA toolkit by default.  You may benefit
+  # from improved performance, reduced file size, or greater hardware suppport by
+  # passing a configuration based on your specific GPU environment.
+  #
+  # config.cudaCapabilities: list of hardware generations to support (e.g., "8.0")
+  # config.cudaForwardCompat: bool for compatibility with future GPU generations
+  #
+  # Please see the accompanying documentation or https://github.com/NixOS/nixpkgs/pull/205351
+
   defaultCudaCapabilities = rec {
     cuda9 = [
       "3.0"
