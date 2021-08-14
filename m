From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jack2: 1.9.17 -> 1.9.19
Date: Sat, 14 Aug 2021 10:15:19 +0000
Message-ID: <133933.patch.f36def801e5e@nixpkgs.nixlore.dev>
In-Reply-To: <133933@nixpkgs.nixlore.dev>
References: <133933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133933/commits/f36def801e5e0338c1f0d469a41504a0226c5723
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/jackaudio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
index 7474a304f032..21333d7859cf 100644
--- a/pkgs/misc/jackaudio/default.nix
+++ b/pkgs/misc/jackaudio/default.nix
@@ -27,13 +27,13 @@ let
 in
 stdenv.mkDerivation rec {
   name = "${prefix}jack2-${version}";
-  version = "1.9.17";
+  version = "1.9.19";
 
   src = fetchFromGitHub {
     owner = "jackaudio";
     repo = "jack2";
     rev = "v${version}";
-    sha256 = "sha256-T6UJpLsXrsIL3HaChfVP52w0v9DCs/sJqty2/kAWNfE=";
+    sha256 = "sha256-h7MPobXclPf7AGJAQYu7mlWstEqB558fV7h/homJSAc=";
   };
 
   nativeBuildInputs = [ pkg-config python makeWrapper wafHook ];
