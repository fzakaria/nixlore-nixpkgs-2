From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] re2: 2021-04-01 -> 2021-08-01
Date: Tue, 17 Aug 2021 18:02:13 +0000
Message-ID: <134503.patch.bfea70a99615@nixpkgs.nixlore.dev>
In-Reply-To: <134503@nixpkgs.nixlore.dev>
References: <134503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134503/commits/bfea70a99615e3b5854e9384c7c8907b2de27ce7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/re2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/re2/default.nix b/pkgs/development/libraries/re2/default.nix
index 9b7a2e910117..58daa6adc3b1 100644
--- a/pkgs/development/libraries/re2/default.nix
+++ b/pkgs/development/libraries/re2/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "re2";
-  version = "2021-04-01";
+  version = "2021-08-01";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "re2";
     rev = version;
-    sha256 = "1iia0883lssj7ckbsr0n7yb3gdw24c8wnl2q5hhzlml23h4ipbh3";
+    sha256 = "sha256-0ZrrAP1VLO+GvX/chuaxP6SDrKvYXeCnGdnRUdZEcNY=";
   };
 
   preConfigure = ''
