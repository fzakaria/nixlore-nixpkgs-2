From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spigot: 20200901 -> 20210527
Date: Thu, 28 Oct 2021 20:25:37 +0000
Message-ID: <143465.patch.7a70ac086c1f@nixpkgs.nixlore.dev>
In-Reply-To: <143465@nixpkgs.nixlore.dev>
References: <143465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143465/commits/7a70ac086c1fcffd0300843cab49a673f21b63a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/spigot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/spigot/default.nix b/pkgs/tools/misc/spigot/default.nix
index a088705036d0..ea6d335d64b2 100644
--- a/pkgs/tools/misc/spigot/default.nix
+++ b/pkgs/tools/misc/spigot/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "spigot";
-  version = "20200901";
+  version = "20210527";
   src = fetchgit {
     url = "https://git.tartarus.org/simon/spigot.git";
     rev = "9910e5bdc203bae6b7bbe1ed4a93f13755c1cae";
-    sha256 = "1az6v9gk0g2k197lr288nmr9jv20bvgc508vn9ic3v7mav7hf5bf";
+    sha256 = "sha256-bhUHz1b17MFishuBwt5eQGyZcrUIiUxPClM8MF/a5qs=";
   };
 
   nativeBuildInputs = [ autoreconfHook halibut perl ];
