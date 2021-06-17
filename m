From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boops: 1.6.0 -> 1.6.2
Date: Thu, 17 Jun 2021 01:30:14 +0000
Message-ID: <127158.patch.1907155283c6@nixpkgs.nixlore.dev>
In-Reply-To: <127158@nixpkgs.nixlore.dev>
References: <127158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127158/commits/1907155283c6480fc30862e783463a7c7df71635
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/boops/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/boops/default.nix b/pkgs/applications/audio/boops/default.nix
index b1b91aaf9de0..9cc6cb7f8acd 100644
--- a/pkgs/applications/audio/boops/default.nix
+++ b/pkgs/applications/audio/boops/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "boops";
-  version = "1.6.0";
+  version = "1.6.2";
 
   src = fetchFromGitHub {
     owner = "sjaehn";
     repo = "BOops";
     rev = version;
-    sha256 = "sha256-7eNvt8PxIZCp83Y5XX5fBolBon4j+HPtu8wrgG8Miok=";
+    sha256 = "sha256-FgaSJ7jtxzS0HmacMMqelj/kXN3MxcPpu9VaOy9eKMU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
