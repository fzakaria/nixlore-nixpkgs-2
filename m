From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kubescape: 2.0.141 -> 2.0.142
Date: Mon, 24 Jan 2022 15:03:08 +0000
Message-ID: <156532.patch.005f015bf3fb@nixpkgs.nixlore.dev>
In-Reply-To: <156532@nixpkgs.nixlore.dev>
References: <156532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156532/commits/005f015bf3fba3e72a6da4056c3bff91f7e0e8bb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/kubescape/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/kubescape/default.nix b/pkgs/tools/security/kubescape/default.nix
index a604cbb80f96..f4af8605a351 100644
--- a/pkgs/tools/security/kubescape/default.nix
+++ b/pkgs/tools/security/kubescape/default.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "kubescape";
-  version = "2.0.141";
+  version = "2.0.142";
 
   src = fetchFromGitHub {
     owner = "armosec";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-4HVxPM+2SaFrhZiaRKwNuultE2df58aJMm9YSwbJBPM=";
+    hash = "sha256-4k2W9XYoV7vRTck8iLZccQ2YjEqxOJfaRCAIG0Rfreo=";
   };
 
   nativeBuildInputs = [
