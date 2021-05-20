From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.prompt_toolkit1: init at 1.0.18
Date: Thu, 20 May 2021 02:49:58 +0000
Message-ID: <123760.patch.904ea3e779e9@nixpkgs.nixlore.dev>
In-Reply-To: <123760@nixpkgs.nixlore.dev>
References: <123760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123760/commits/904ea3e779e964bd3d85eed369ea30e7d1030f8c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 58a6d6e49f9c..b855e3e4741a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5271,6 +5271,8 @@ in {
 
   prompt_toolkit = callPackage ../development/python-modules/prompt_toolkit { };
 
+  prompt_toolkit1 = callPackage ../development/python-modules/prompt_toolkit/1.nix { };
+
   property-manager = callPackage ../development/python-modules/property-manager { };
 
   protego = callPackage ../development/python-modules/protego { };
