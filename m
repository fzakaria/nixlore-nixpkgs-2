From: "Mert Akengin" <5755154+spacelatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Update pkgs/tools/networking/openfortivpn/default.nix
Date: Mon, 25 Oct 2021 12:56:29 +0000
Message-ID: <142854.patch.647fa5c487c9@nixpkgs.nixlore.dev>
In-Reply-To: <142854@nixpkgs.nixlore.dev>
References: <142854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142854/commits/647fa5c487c91d4964606e2d009d846fb148921c
X-GitHub-Login: spacelatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/openfortivpn/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openfortivpn/default.nix b/pkgs/tools/networking/openfortivpn/default.nix
index 561e6eca1165..b4f324e6b48f 100644
--- a/pkgs/tools/networking/openfortivpn/default.nix
+++ b/pkgs/tools/networking/openfortivpn/default.nix
@@ -1,7 +1,8 @@
 { stdenv, lib, fetchFromGitHub, autoreconfHook, pkg-config
 , openssl
-, ppp     ? null
-, systemd ? null }:
+, ppp
+, systemd
+}:
 
 let
   withSystemd = stdenv.isLinux && !(systemd == null);
