From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/caroline/default.nix
Date: Tue, 21 Jun 2022 15:52:47 +0000
Message-ID: <178459.patch.00f18e18e351@nixpkgs.nixlore.dev>
In-Reply-To: <178459@nixpkgs.nixlore.dev>
References: <178459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178459/commits/00f18e18e351ccd3955bd9395e731b054accc19f
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/caroline/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/caroline/default.nix b/pkgs/development/libraries/caroline/default.nix
index a7a6e8fe8977..6b94df2f64a1 100644
--- a/pkgs/development/libraries/caroline/default.nix
+++ b/pkgs/development/libraries/caroline/default.nix
@@ -1,4 +1,4 @@
-{stdenv, lib, fetchFromGitHub, vala, meson, ninja, pkg-config, glib, libgee, gtk3}:
+{ stdenv, lib, fetchFromGitHub, vala, meson, ninja, pkg-config, glib, libgee, gtk3 }:
 
 stdenv.mkDerivation rec {
   pname = "caroline";
