From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/science/machine-learning/nengo-gui/default.nix
Date: Mon, 12 Jul 2021 13:41:36 +0000
Message-ID: <130015.patch.e0448c3667b2@nixpkgs.nixlore.dev>
In-Reply-To: <130015@nixpkgs.nixlore.dev>
References: <130015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130015/commits/e0448c3667b2bf6767d5d09d2cf387252a4f0273
X-GitHub-Login: arjix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/machine-learning/nengo-gui/default.nix             | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/science/machine-learning/nengo-gui/default.nix b/pkgs/applications/science/machine-learning/nengo-gui/default.nix
index 34db92b6f1bc..6380f25177cb 100644
--- a/pkgs/applications/science/machine-learning/nengo-gui/default.nix
+++ b/pkgs/applications/science/machine-learning/nengo-gui/default.nix
@@ -1,5 +1,4 @@
-{ lib, fetchFromGitHub, python3Packages
-}:
+{ lib, fetchFromGitHub, python3Packages }:
 
 python3Packages.buildPythonPackage rec {
   pname = "nengo-gui";
