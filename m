From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] fetchFirefoxAddon: rename to use camelCase
Date: Sun, 28 Jun 2020 14:18:18 +0000
Message-ID: <91724.patch.b89c0fcebd6e@nixpkgs.nixlore.dev>
In-Reply-To: <91724@nixpkgs.nixlore.dev>
References: <91724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91724/commits/b89c0fcebd6ed64e84bd26e15379fd4c22b01b9e
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0c6cb7ecd60..a8061f8c19e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -365,7 +365,7 @@ in
 
   fetchhg = callPackage ../build-support/fetchhg { };
 
-  fetchfirefoxaddon = callPackage ../build-support/fetchfirefoxaddon {};
+  fetchFirefoxAddon = callPackage ../build-support/fetchfirefoxaddon {};
 
   # `fetchurl' downloads a file from the network.
   fetchurl = if stdenv.buildPlatform != stdenv.hostPlatform
