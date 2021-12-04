From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/remote/waypipe/default.nix
Date: Sat, 04 Dec 2021 15:14:42 +0000
Message-ID: <148600.patch.4972dbf565e1@nixpkgs.nixlore.dev>
In-Reply-To: <148600@nixpkgs.nixlore.dev>
References: <148600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148600/commits/4972dbf565e12af430cbe03dc3a985f8a2875f18
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/remote/waypipe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/waypipe/default.nix b/pkgs/applications/networking/remote/waypipe/default.nix
index 485526c61ef7..8bde51d8937c 100644
--- a/pkgs/applications/networking/remote/waypipe/default.nix
+++ b/pkgs/applications/networking/remote/waypipe/default.nix
@@ -4,7 +4,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "waypipe-unstable";
+  pname = "waypipe";
   version = "0.8.2";
 
   src = fetchFromGitLab {
