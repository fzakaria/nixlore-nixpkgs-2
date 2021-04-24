From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python3Packages.hydra-core: Fix lexicographic ordering in top-level
Date: Sat, 24 Apr 2021 11:30:46 +0000
Message-ID: <120517.patch.ace412fdd688@nixpkgs.nixlore.dev>
In-Reply-To: <120517@nixpkgs.nixlore.dev>
References: <120517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120517/commits/ace412fdd688595c8db1d43d39f10653918ac985
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 83ce9389edbb..b792c01588b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4685,10 +4685,10 @@ self: super: with self; {
 
   hy = callPackage ../development/python-modules/hy { };
 
-  hydra-core = callPackage ../development/python-modules/hydra-core { };
-
   hydra-check = callPackage ../development/python-modules/hydra-check { };
 
+  hydra-core = callPackage ../development/python-modules/hydra-core { };
+
   hydrawiser = callPackage ../development/python-modules/hydrawiser { };
 
   hydrus-api = callPackage ../development/python-modules/hydrus-api { };
