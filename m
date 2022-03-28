From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add missing entry in all-packages.nix
Date: Mon, 28 Mar 2022 15:44:26 +0000
Message-ID: <166102.patch.b47cbc2b4fdb@nixpkgs.nixlore.dev>
In-Reply-To: <166102@nixpkgs.nixlore.dev>
References: <166102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166102/commits/b47cbc2b4fdb83f9d461d32abb0c97830499d5d1
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad9eae28faa5..40c9c2580c7b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8490,6 +8490,8 @@ with pkgs;
 
   ntfy = callPackage ../tools/misc/ntfy {};
 
+  ntfysh = callPackage ../tools/misc/ntfysh {};
+
   ntirpc = callPackage ../development/libraries/ntirpc { };
 
   ntopng = callPackage ../tools/networking/ntopng { };
