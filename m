From: "Alexander Ben Nasrallah" <me@abn.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] supertux: add missing libSM, libICE and libXext dependency
Date: Wed, 31 Aug 2022 11:49:37 +0000
Message-ID: <189103.patch.b89aa8ceee29@nixpkgs.nixlore.dev>
In-Reply-To: <189103@nixpkgs.nixlore.dev>
References: <189103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189103/commits/b89aa8ceee29dd45220f0f9471b0b984de2027c7
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/supertux/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/supertux/default.nix b/pkgs/games/supertux/default.nix
index 7f18167476a4..2e84fc32d109 100644
--- a/pkgs/games/supertux/default.nix
+++ b/pkgs/games/supertux/default.nix
@@ -10,6 +10,9 @@
 , libvorbis
 , libGLU
 , libGL
+, libSM
+, libICE
+, libXext
 , openal
 , boost
 , glew
@@ -37,6 +40,9 @@ stdenv.mkDerivation rec {
     libvorbis
     libGLU
     libGL
+    libSM
+    libICE
+    libXext
     openal
     boost
     glew
