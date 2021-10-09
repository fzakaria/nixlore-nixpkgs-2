From: "Jim Garrison" <jim@garrison.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ekam: add `unstable-` to version
Date: Sat, 09 Oct 2021 02:44:51 +0000
Message-ID: <141064.patch.ed373dcc2eaf@nixpkgs.nixlore.dev>
In-Reply-To: <141064@nixpkgs.nixlore.dev>
References: <141064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141064/commits/ed373dcc2eaf98074358d7dc2133067e95d61f79
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/build-managers/ekam/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/ekam/default.nix b/pkgs/development/tools/build-managers/ekam/default.nix
index 2501e90ca4b9..6a3d5058a37a 100644
--- a/pkgs/development/tools/build-managers/ekam/default.nix
+++ b/pkgs/development/tools/build-managers/ekam/default.nix
@@ -2,7 +2,8 @@
 
 stdenv.mkDerivation {
   pname = "ekam";
-  version = "2021-09-18";
+  version = "unstable-2021-09-18";
+
   src = fetchFromGitHub {
     owner = "capnproto";
     repo = "ekam";
