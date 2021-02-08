From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
Date: Mon, 08 Feb 2021 17:19:43 +0000
Message-ID: <112414.patch.640a9293935a@nixpkgs.nixlore.dev>
In-Reply-To: <112414@nixpkgs.nixlore.dev>
References: <112414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112414/commits/640a9293935a7f7844e771e9cfd5dd270c5149dd
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/hal-hardware-analyzer/default.nix      | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix b/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
index 4416aba6c7d1..e84e9b7400e4 100644
--- a/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
+++ b/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
@@ -1,7 +1,6 @@
 { lib, stdenv, fetchFromGitHub, cmake, ninja, pkg-config, python3Packages
 , boost, rapidjson, qtbase, qtsvg, igraph, spdlog, wrapQtAppsHook
-, fmt, graphviz, llvmPackages
-, z3
+, fmt, graphviz, llvmPackages, z3
 }:
 
 stdenv.mkDerivation rec {
