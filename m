From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio: unset broken on aarch64
Date: Tue, 19 Jul 2022 09:46:18 +0000
Message-ID: <182074.patch.5d246a01e6fc@nixpkgs.nixlore.dev>
In-Reply-To: <182074@nixpkgs.nixlore.dev>
References: <182074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182074/commits/5d246a01e6fca6ca2e295b7d1a976dbe0b54d04e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6b5849cb4f60daf47a62ca41f49029e1b1e84760)
---
 pkgs/development/embedded/platformio/core.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
index f44ba4e95b8e..8a775b825152 100644
--- a/pkgs/development/embedded/platformio/core.nix
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -148,7 +148,6 @@ with python.pkgs; buildPythonApplication rec {
   '';
 
   meta = with lib; {
-    broken = stdenv.isAarch64;
     description = "An open source ecosystem for IoT development";
     homepage = "https://platformio.org";
     license = licenses.asl20;
