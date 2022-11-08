From: "Joseph Irwin" <joseph.irwin.gt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peep: 0.1.4-post.2021-08-17 -> 0.1.6
Date: Tue, 08 Nov 2022 12:33:41 +0000
Message-ID: <200199.patch.cad445d5ba2b@nixpkgs.nixlore.dev>
In-Reply-To: <200199@nixpkgs.nixlore.dev>
References: <200199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200199/commits/cad445d5ba2b9c5bb66bd64b4f52f1fc31e8c12a
X-GitHub-Login: cordarei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ryochack/peep/releases/tag/v0.1.6
---
 pkgs/tools/misc/peep/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/peep/default.nix b/pkgs/tools/misc/peep/default.nix
index 6fdacce9e5f1..ba915dfcfcc8 100644
--- a/pkgs/tools/misc/peep/default.nix
+++ b/pkgs/tools/misc/peep/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "peep";
-  version = "0.1.4-post.2021-08-17";
+  version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "ryochack";
     repo = "peep";
-    rev = "0eceafe16ff1f9c6d6784cca75b6f612c38901c4";
-    sha256 = "sha256-HtyT9kFS7derPhiBzICHIz3AvYVcYpUj1OW+t5RivRs=";
+    rev = "55c13d3672cf0002105c04decdd180e9189f1a1c";
+    sha256 = "sha256-6Y7ZI0kIPE7uMMOkXgm75JMEec090xZPBJFJr9DaswA=";
   };
 
-  cargoSha256 = "sha256-sHsmHCMuHc56Mkqk2NUtZgC0RGyqhPvW1fKHkEAhqYk=";
+  cargoSha256 = "sha256-CDWa03H8vWfhx2dwZU5rAV3fSwAGqCIPcvl+lTG4npE=";
 
   meta = with lib; {
     description = "The CLI text viewer tool that works like less command on small pane within the terminal window";
