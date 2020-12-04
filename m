From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openhantek6022: 3.1.3 -> 3.1.4
Date: Fri, 04 Dec 2020 18:58:05 +0000
Message-ID: <105902.patch.07d0885e55b9@nixpkgs.nixlore.dev>
In-Reply-To: <105902@nixpkgs.nixlore.dev>
References: <105902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105902/commits/07d0885e55b93a38c5d3d3bd5452ce389fa1d80a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/openhantek6022/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/openhantek6022/default.nix b/pkgs/applications/science/electronics/openhantek6022/default.nix
index acdac346fd3b..6ee73c63512e 100644
--- a/pkgs/applications/science/electronics/openhantek6022/default.nix
+++ b/pkgs/applications/science/electronics/openhantek6022/default.nix
@@ -2,13 +2,13 @@
 
 mkDerivation rec {
   pname = "openhantek6022";
-  version = "3.1.3";
+  version = "3.1.4";
 
   src = fetchFromGitHub {
     owner = "OpenHantek";
     repo = "OpenHantek6022";
     rev = version;
-    sha256 = "1n4l8ks5808d99zj1vj0ck0v1lb9s7iv3ahww7ximbf9iha39pbm";
+    sha256 = "0apbid2j1bqh5zd67ah8mq5dxq3r79lp8baj2fl481hxm2r3nvms";
   };
 
   nativeBuildInputs = [ cmake makeWrapper ];
