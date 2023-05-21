From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.k-diffusion: 0.0.14 -> 0.0.15
Date: Sun, 21 May 2023 15:42:55 +0000
Message-ID: <233254.patch.b67f852f78e4@nixpkgs.nixlore.dev>
In-Reply-To: <233254@nixpkgs.nixlore.dev>
References: <233254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233254/commits/b67f852f78e417a5fac95854e6c63b4b4f4ef6dc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/crowsonkb/k-diffusion/compare/v0.0.14...v0.0.15
---
 pkgs/development/python-modules/k-diffusion/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/k-diffusion/default.nix b/pkgs/development/python-modules/k-diffusion/default.nix
index 0d1410a5ced0..2351030ae8fd 100644
--- a/pkgs/development/python-modules/k-diffusion/default.nix
+++ b/pkgs/development/python-modules/k-diffusion/default.nix
@@ -24,18 +24,18 @@
 
 buildPythonPackage rec {
   pname = "k-diffusion";
-  version = "0.0.14";
+  version = "0.0.15";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "crowsonkb";
     repo = "k-diffusion";
     rev = "v${version}";
-    hash = "sha256-KKVgk+1hidDBVaRnXjoqwuSRydI10OPHK3YModAizZU=";
+    hash = "sha256-yEvJ4BNmUlGXDygU8/ZOt3/rbDK4d5h26ix15h+cuRc=";
   };
 
   propagatedBuildInputs = [
-   accelerate
+    accelerate
     clean-fid
     clip-anytorch
     einops
