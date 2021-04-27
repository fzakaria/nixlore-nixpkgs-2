From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jack2: 1.9.17 -> 1.9.18
Date: Tue, 27 Apr 2021 04:21:46 +0000
Message-ID: <120810.patch.8f9fff8e0921@nixpkgs.nixlore.dev>
In-Reply-To: <120810@nixpkgs.nixlore.dev>
References: <120810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120810/commits/8f9fff8e09216ec3e46c4657036a8fe33b30fc0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/jackaudio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
index 9dd973674412..2f08218ffc71 100644
--- a/pkgs/misc/jackaudio/default.nix
+++ b/pkgs/misc/jackaudio/default.nix
@@ -27,13 +27,13 @@ let
 in
 stdenv.mkDerivation rec {
   name = "${prefix}jack2-${version}";
-  version = "1.9.17";
+  version = "1.9.18";
 
   src = fetchFromGitHub {
     owner = "jackaudio";
     repo = "jack2";
     rev = "v${version}";
-    sha256 = "sha256-T6UJpLsXrsIL3HaChfVP52w0v9DCs/sJqty2/kAWNfE=";
+    sha256 = "sha256-9+2jAA/0oSJ47tQl7vlRwsKcmgxD3jCQK29osMJCE7A=";
   };
 
   nativeBuildInputs = [ pkg-config python makeWrapper wafHook ];
