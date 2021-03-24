From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epubcheck: 4.2.4 -> 4.2.5
Date: Wed, 24 Mar 2021 01:26:20 +0000
Message-ID: <117432.patch.a3c35acbb830@nixpkgs.nixlore.dev>
In-Reply-To: <117432@nixpkgs.nixlore.dev>
References: <117432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117432/commits/a3c35acbb830cab4f483704c289d1ca7c30907d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/epubcheck/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/epubcheck/default.nix b/pkgs/tools/text/epubcheck/default.nix
index 88ead40541f1..5372e86ac852 100644
--- a/pkgs/tools/text/epubcheck/default.nix
+++ b/pkgs/tools/text/epubcheck/default.nix
@@ -3,11 +3,11 @@
 
 stdenv.mkDerivation rec {
   pname = "epubcheck";
-  version = "4.2.4";
+  version = "4.2.5";
 
   src = fetchzip {
     url = "https://github.com/w3c/epubcheck/releases/download/v${version}/epubcheck-${version}.zip";
-    sha256 = "02iy62b9wa5shxggflx99kv2q9xkilcsq94s0gbfq4m2aqjgzfwx";
+    sha256 = "sha256-UdAft6Cucfs3/vc+/jhOg6TL/iPzbA9h7meHyJjwfk0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
