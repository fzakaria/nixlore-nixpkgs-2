From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/os-specific/linux/kernel/perf/default.nix
Date: Thu, 27 Oct 2022 08:48:17 +0000
Message-ID: <198028.patch.677a31c958ed@nixpkgs.nixlore.dev>
In-Reply-To: <198028@nixpkgs.nixlore.dev>
References: <198028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198028/commits/677a31c958edb29d3cff3ea37cee9681d2f89056
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/perf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
index b8851772ed85..b63958626dd8 100644
--- a/pkgs/os-specific/linux/kernel/perf/default.nix
+++ b/pkgs/os-specific/linux/kernel/perf/default.nix
@@ -40,7 +40,7 @@
 }:
 let
   d3-flame-graph-templates = stdenv.mkDerivation rec {
-    name = "d3-flame-graph-templates";
+    pname = "d3-flame-graph-templates";
     version = "4.1.3";
 
     src = fetchurl {
