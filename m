From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/matplotx/default.nix
Date: Wed, 19 Apr 2023 15:13:47 +0000
Message-ID: <227075.patch.40585aa568e7@nixpkgs.nixlore.dev>
In-Reply-To: <227075@nixpkgs.nixlore.dev>
References: <227075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227075/commits/40585aa568e79423720019a66c315b3acb389549
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matplotx/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/matplotx/default.nix b/pkgs/development/python-modules/matplotx/default.nix
index fea3b690e5b4..7acb17c93667 100644
--- a/pkgs/development/python-modules/matplotx/default.nix
+++ b/pkgs/development/python-modules/matplotx/default.nix
@@ -8,8 +8,6 @@
 , networkx
 , pypng
 , scipy
-, imageio
-, pytest-cov
 }:
 
 buildPythonPackage rec {
