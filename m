From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soundtouch: 2.2 -> 2.3.0
Date: Fri, 27 Aug 2021 22:39:06 +0000
Message-ID: <135972.patch.be634884fd98@nixpkgs.nixlore.dev>
In-Reply-To: <135972@nixpkgs.nixlore.dev>
References: <135972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135972/commits/be634884fd98e0be03f5fdb0fccf9837e733ea1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/soundtouch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/soundtouch/default.nix b/pkgs/development/libraries/soundtouch/default.nix
index b29095f7e199..7e6bf5f40f25 100644
--- a/pkgs/development/libraries/soundtouch/default.nix
+++ b/pkgs/development/libraries/soundtouch/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "soundtouch";
-  version = "2.2";
+  version = "2.3.0";
 
   src = fetchFromGitLab {
     owner = pname;
     repo = pname;
     rev = version;
-    sha256 = "12i6yg8vvqwyk412lxl2krbfby6hnxld8qxy0k4m5xp4g94jiq4p";
+    sha256 = "sha256-J4+0UktRhNTHffYURImueQ4/zlNH1m8oBSkjy5qVsJY=";
   };
 
   nativeBuildInputs = [ autoconf automake libtool ];
