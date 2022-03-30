From: "FedX" <FedX-sudo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/security/aeskeyfind/default.nix
Date: Wed, 30 Mar 2022 13:41:39 +0000
Message-ID: <166420.patch.f26d63e26524@nixpkgs.nixlore.dev>
In-Reply-To: <166420@nixpkgs.nixlore.dev>
References: <166420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166420/commits/f26d63e2652478c09df8fedfd599b433ff5d0d0b
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: papojari <papojari-git.ovoid@aleeas.com>
---
 pkgs/tools/security/aeskeyfind/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/aeskeyfind/default.nix b/pkgs/tools/security/aeskeyfind/default.nix
index 6c0107209076..08b2481ff00d 100644
--- a/pkgs/tools/security/aeskeyfind/default.nix
+++ b/pkgs/tools/security/aeskeyfind/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Locates 128-bit and 256-bit AES keys in a captured memory image";
     homepage = "https://citp.princeton.edu/our-work/memory/";
-    license = bsd3;
+    license = licenses.bsd3;
     maintainers = with maintainers; [ fedx-sudo ];
   };
 
