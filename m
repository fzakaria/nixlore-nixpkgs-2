From: "Vegard Strand Lende" <lende.vegard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/science/electronics/verilator/default.nix
Date: Fri, 28 Jan 2022 10:41:52 +0000
Message-ID: <157122.patch.f1174afcb869@nixpkgs.nixlore.dev>
In-Reply-To: <157122@nixpkgs.nixlore.dev>
References: <157122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157122/commits/f1174afcb869d0de6683f18d6c834272551a9416
X-GitHub-Login: nekronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/science/electronics/verilator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/verilator/default.nix b/pkgs/applications/science/electronics/verilator/default.nix
index b6622a8530aa..e4a62c0d5d6c 100644
--- a/pkgs/applications/science/electronics/verilator/default.nix
+++ b/pkgs/applications/science/electronics/verilator/default.nix
@@ -7,8 +7,8 @@ stdenv.mkDerivation rec {
   version = "4.218";
 
   src = fetchFromGitHub {
-    owner = "${pname}";
-    repo = "${pname}";
+    owner = pname;
+    repo = pname;
     rev = "v${version}";
     sha256 = "sha256-FukC60z7Y3bb3I/dgzqCh6kFP6DDBOGi0M8IIZ50P3g=";
   };
