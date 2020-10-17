From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catch: 1.12.2 -> 3.0.0-preview3
Date: Sat, 17 Oct 2020 21:22:42 +0000
Message-ID: <100882.patch.96b87f8a635b@nixpkgs.nixlore.dev>
In-Reply-To: <100882@nixpkgs.nixlore.dev>
References: <100882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100882/commits/96b87f8a635bbdc6d06980e9e0efd064d26de794
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/catch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/catch/default.nix b/pkgs/development/libraries/catch/default.nix
index 36d4960cdccb..24186664bd27 100644
--- a/pkgs/development/libraries/catch/default.nix
+++ b/pkgs/development/libraries/catch/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "catch";
-  version = "1.12.2";
+  version = "3.0.0-preview3";
 
   src = fetchFromGitHub {
     owner = "catchorg";
     repo = "Catch";
     rev = "v${version}";
-    sha256 = "1gdp5wm8khn02g2miz381llw3191k7309qj8s3jd6sasj01rhf23";
+    sha256 = "06bmwrd9bsfngxj04id9rxmppqpnalsk11kgh823xdsa72sh44xg";
   };
 
   nativeBuildInputs = [ cmake ];
