From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] playonlinux: format
Date: Sat, 06 Feb 2021 01:47:38 +0000
Message-ID: <112093.patch.4883df8bc56e@nixpkgs.nixlore.dev>
In-Reply-To: <112093@nixpkgs.nixlore.dev>
References: <112093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112093/commits/4883df8bc56ec263e04eada144a3783f20662e9d
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/playonlinux/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/playonlinux/default.nix b/pkgs/applications/misc/playonlinux/default.nix
index e5d4cf223b0d..320d771bc67c 100644
--- a/pkgs/applications/misc/playonlinux/default.nix
+++ b/pkgs/applications/misc/playonlinux/default.nix
@@ -82,7 +82,6 @@ in stdenv.mkDerivation {
     makeFlagsArray+=(PYTHON="python -m py_compile")
   '';
 
-
   buildInputs = [
     xorg.libX11
     libGL
