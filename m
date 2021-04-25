From: "Philipp Kern" <pkern@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jitsi-videobridge: 2.1-416-g2f43d1b4 -> 2.1-478-gc6da57bd
Date: Sun, 25 Apr 2021 10:11:30 +0000
Message-ID: <120583.patch.71862e66cd9e@nixpkgs.nixlore.dev>
In-Reply-To: <120583@nixpkgs.nixlore.dev>
References: <120583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120583/commits/71862e66cd9ebfc1e17961970bce1eadce487799
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jitsi-videobridge/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jitsi-videobridge/default.nix b/pkgs/servers/jitsi-videobridge/default.nix
index 35cd6906012d..8641bcb78f83 100644
--- a/pkgs/servers/jitsi-videobridge/default.nix
+++ b/pkgs/servers/jitsi-videobridge/default.nix
@@ -2,10 +2,10 @@
 
 let
   pname = "jitsi-videobridge2";
-  version = "2.1-416-g2f43d1b4";
+  version = "2.1-478-gc6da57bd";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
-    sha256 = "0s9wmbba1nlpxaawzmaqg92882y5sfs2ws64w5sqvpi7n77hy54m";
+    sha256 = "1z439nmjl42gigl1xraw5s9f58fj1nmv4nqalqd5li4sgym368n8";
   };
 in
 stdenv.mkDerivation {
