From: "Mert Akengin" <5755154+spacelatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Update pkgs/tools/networking/openfortivpn/default.nix
Date: Mon, 25 Oct 2021 12:56:37 +0000
Message-ID: <142854.patch.d087b87ace5e@nixpkgs.nixlore.dev>
In-Reply-To: <142854@nixpkgs.nixlore.dev>
References: <142854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142854/commits/d087b87ace5e81deb0b6274610b4f07f7c0a4f57
X-GitHub-Login: spacelatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/openfortivpn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openfortivpn/default.nix b/pkgs/tools/networking/openfortivpn/default.nix
index 6c02e324d048..15711e8d43b2 100644
--- a/pkgs/tools/networking/openfortivpn/default.nix
+++ b/pkgs/tools/networking/openfortivpn/default.nix
@@ -2,8 +2,8 @@
 , openssl
 , ppp
 , systemd
-, withSystemd = stdenv.isLinux;
-, withPpp = stdenv.isLinux;
+, withSystemd ? stdenv.isLinux
+, withPpp ? stdenv.isLinux
 }:
 
 stdenv.mkDerivation rec {
