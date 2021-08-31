From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Tue, 31 Aug 2021 18:45:25 +0000
Message-ID: <136326.patch.dead56b7f1d9@nixpkgs.nixlore.dev>
In-Reply-To: <136326@nixpkgs.nixlore.dev>
References: <136326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136326/commits/dead56b7f1d94445e09966831bcb515bb3d09104
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/darktile/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/darktile/default.nix b/pkgs/applications/terminal-emulators/darktile/default.nix
index 3cd12c730b89..f63232949501 100644
--- a/pkgs/applications/terminal-emulators/darktile/default.nix
+++ b/pkgs/applications/terminal-emulators/darktile/default.nix
@@ -2,10 +2,8 @@
 , buildGoModule
 , fetchFromGitHub
 , lib
-
 , go
 , pkg-config
-
 , libX11
 , libXcursor
 , libXrandr
@@ -13,7 +11,8 @@
 , libXi
 , libXext
 , libXxf86vm
-, libGL }:
+, libGL
+}:
 
 stdenv.mkDerivation rec {
   pname = "darktile";
