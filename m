From: "Arik Grahl" <mail@arik-grahl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] reformat code
Date: Sun, 11 Sep 2022 09:01:06 +0000
Message-ID: <190760.patch.24a241012236@nixpkgs.nixlore.dev>
In-Reply-To: <190760@nixpkgs.nixlore.dev>
References: <190760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190760/commits/24a24101223681e6c73671c69f3df9a401f97a54
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/konf/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/konf/default.nix b/pkgs/development/tools/konf/default.nix
index 846595a9c8e0..fa8726b6ea98 100644
--- a/pkgs/development/tools/konf/default.nix
+++ b/pkgs/development/tools/konf/default.nix
@@ -1,15 +1,16 @@
 { lib
 , buildGoModule
-, fetchFromGitHub }:
+, fetchFromGitHub
+}:
 
 buildGoModule rec {
   pname = "konf";
   version = "0.2.0";
 
   src = fetchFromGitHub {
-    rev    = "main";
-    owner  = "SimonTheLeg";
-    repo   = "konf-go";
+    rev = "main";
+    owner = "SimonTheLeg";
+    repo = "konf-go";
     sha256 = "sha256-UeuR7lsNG2Y0hdpQA5NXBUlSvYeixyKS73N95z5TZ7k=";
   };
 
