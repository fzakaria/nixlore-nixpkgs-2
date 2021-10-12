From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/misc/toot/default.nix
Date: Tue, 12 Oct 2021 09:38:09 +0000
Message-ID: <141354.patch.422941878dfd@nixpkgs.nixlore.dev>
In-Reply-To: <141354@nixpkgs.nixlore.dev>
References: <141354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141354/commits/422941878dfd6213d5428bd7bd03860f710fc5db
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/toot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/toot/default.nix b/pkgs/applications/misc/toot/default.nix
index 81cb0e002c06..933464b62631 100644
--- a/pkgs/applications/misc/toot/default.nix
+++ b/pkgs/applications/misc/toot/default.nix
@@ -1,7 +1,7 @@
 { lib, fetchFromGitHub, python3Packages }:
 
 python3Packages.buildPythonApplication rec {
-  pname   = "toot";
+  pname = "toot";
   version = "0.28.0";
 
   src = fetchFromGitHub {
