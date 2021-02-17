From: "Tomas Bravo" <66133083+tcbravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ashuffle: 3.4.0 -> 3.10.1
Date: Wed, 17 Feb 2021 16:28:19 +0000
Message-ID: <113413.patch.3a367a7d4ffc@nixpkgs.nixlore.dev>
In-Reply-To: <113413@nixpkgs.nixlore.dev>
References: <113413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113413/commits/3a367a7d4ffcfa52e6df28e8b8633aae3a92aca7
X-GitHub-Login: tcbravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ashuffle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/ashuffle/default.nix b/pkgs/applications/audio/ashuffle/default.nix
index cf3321e241f0..e445132ee3c0 100644
--- a/pkgs/applications/audio/ashuffle/default.nix
+++ b/pkgs/applications/audio/ashuffle/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ashuffle";
-  version = "3.4.0";
+  version = "3.10.1";
 
   src = fetchFromGitHub {
     owner = "joshkunz";
     repo = "ashuffle";
     rev = "v${version}";
-    sha256 = "09q6lwgc1dc8bg1mb9js9qz3xcsxph3548nxzvyb4v8111gixrp7";
+    sha256 = "103jhajqwryiaf52qqgshajcnsxsz4l8gn3sz6bxs7k0yq5x1knr";
     fetchSubmodules = true;
   };
 
