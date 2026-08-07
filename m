From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] vpnc: fix version date
Date: Fri, 07 Aug 2026 01:27:09 +0000
Message-ID: <550063.patch.4fad946104bf@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/4fad946104bf06cdee5f4a10fe85b31c024609c2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/streambinder/vpnc/commit/6a70db13f6e9201101e1c4890393566be6000e6a was made at 2025-05-20
---
 pkgs/by-name/vp/vpnc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vp/vpnc/package.nix b/pkgs/by-name/vp/vpnc/package.nix
index a3d93d276643..c4a3ab311629 100644
--- a/pkgs/by-name/vp/vpnc/package.nix
+++ b/pkgs/by-name/vp/vpnc/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation {
   pname = "vpnc";
-  version = "0-unstable-2025-06-16";
+  version = "0-unstable-2025-05-20";
 
   src = fetchFromGitHub {
     owner = "streambinder";
