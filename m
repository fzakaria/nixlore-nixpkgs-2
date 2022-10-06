From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimraylib-now: init at 0.15.0
Date: Thu, 06 Oct 2022 22:18:44 +0000
Message-ID: <194822.patch.914ce95bca08@nixpkgs.nixlore.dev>
In-Reply-To: <194822@nixpkgs.nixlore.dev>
References: <194822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194822/commits/914ce95bca080a1ae2a117d566492ed9bab0069d
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/nim-packages/nimraylib-now/default.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix                         | 2 ++
 2 files changed, 10 insertions(+)
 create mode 100644 pkgs/development/nim-packages/nimraylib-now/default.nix

diff --git a/pkgs/development/nim-packages/nimraylib-now/default.nix b/pkgs/development/nim-packages/nimraylib-now/default.nix
new file mode 100644
index 000000000000..56b79177257a
--- /dev/null
+++ b/pkgs/development/nim-packages/nimraylib-now/default.nix
@@ -0,0 +1,8 @@
+{ fetchFromGitHub }:
+
+fetchFromGitHub {
+  owner = "greenfork";
+  repo = "nimraylib_now";
+  rev = "v0.15.0";
+  sha256 = "sha256-18YiAzJ46dpD5JN+gH0MWKchZ5YLPBNcm9eVFnyy2Sw";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7630b461e5c3..bd7c0f79dcd5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14468,6 +14468,8 @@ with pkgs;
 
   nimlsp = callPackage ../development/tools/misc/nimlsp { };
 
+  nimraylib-now = callPackage ../development/nim-packages/nimraylib-now { };
+
   neko = callPackage ../development/compilers/neko { };
 
   nextpnr = callPackage ../development/compilers/nextpnr { };
