From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vladimir.cunat@nic.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xdp-tools: 1.2.5 -> 1.2.6
Date: Sun, 07 Aug 2022 14:20:15 +0000
Message-ID: <185559.patch.67902931f49b@nixpkgs.nixlore.dev>
In-Reply-To: <185559@nixpkgs.nixlore.dev>
References: <185559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185559/commits/67902931f49b3262f3a5de4627779a6b14c2a812
X-GitHub-Login: RealTirex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/xdp-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/xdp-tools/default.nix b/pkgs/tools/networking/xdp-tools/default.nix
index c388b3019e30..188b28f63b52 100644
--- a/pkgs/tools/networking/xdp-tools/default.nix
+++ b/pkgs/tools/networking/xdp-tools/default.nix
@@ -17,13 +17,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "xdp-tools";
-  version = "1.2.5";
+  version = "1.2.6";
 
   src = fetchFromGitHub {
     owner = "xdp-project";
     repo = "xdp-tools";
     rev = "v${version}";
-    sha256 = "sha256-Kyay5j+87nOZ9C+DI8MI6zhkWqspIHiTfW9Di5uVWzY=";
+    sha256 = "xKxR20Jz+pGKzazFoZe0i0pv7AuaxdL8Yt3IE4JAje8=";
   };
 
   buildInputs = [
