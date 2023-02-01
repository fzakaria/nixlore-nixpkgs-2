From: "Masanori Misono" <m.misono760@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bpftrace: 0.16.0 -> 0.17.0
Date: Wed, 01 Feb 2023 15:17:54 +0000
Message-ID: <214001.patch.a584e6cf08c8@nixpkgs.nixlore.dev>
In-Reply-To: <214001@nixpkgs.nixlore.dev>
References: <214001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214001/commits/a584e6cf08c8adcc4c72963a9691c0dff323ae9c
X-GitHub-Login: mmisono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/bpftrace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/bpftrace/default.nix b/pkgs/os-specific/linux/bpftrace/default.nix
index 0c6a6f648672..cb58ed48bb13 100644
--- a/pkgs/os-specific/linux/bpftrace/default.nix
+++ b/pkgs/os-specific/linux/bpftrace/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bpftrace";
-  version = "0.16.0";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner  = "iovisor";
     repo   = "bpftrace";
     rev    = "v${version}";
-    sha256 = "sha256-S43KS/qpzxU+Sgkcud4Cyx4yRjaT6SZzLv6R6bg5I2w=";
+    sha256 = "sha256-PBqq3u8zym+RY6xudJ66ItzDZEJBNvJDtve1GtxcOdQ=";
   };
 
   buildInputs = with llvmPackages;
