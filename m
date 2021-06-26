From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] Add gtk3
Date: Sat, 26 Jun 2021 23:33:51 +0000
Message-ID: <128262.patch.1b5e271fe191@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262/commits/1b5e271fe19117ecc0a42fb40726f3deeb3b3d97
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/aws-client-vpn/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
index 0e7e2faf4f16..5486ed5d8a5c 100644
--- a/pkgs/applications/networking/aws-client-vpn/default.nix
+++ b/pkgs/applications/networking/aws-client-vpn/default.nix
@@ -3,6 +3,7 @@
 , curl
 , dpkg
 , fetchurl
+, gtk3
 , icu
 , kerberos
 , lttng-ust
@@ -34,6 +35,7 @@ stdenv.mkDerivation rec {
 
   postFixup = let libPath = lib.makeLibraryPath [
     curl
+    gtk3
     icu
     kerberos
     lttng-ust
