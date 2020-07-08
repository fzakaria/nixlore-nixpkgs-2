From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convos: 4.22 -> 4.23
Date: Wed, 08 Jul 2020 11:06:02 +0000
Message-ID: <92702.patch.aa72205323a1@nixpkgs.nixlore.dev>
In-Reply-To: <92702@nixpkgs.nixlore.dev>
References: <92702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92702/commits/aa72205323a1b6e8e044e1dd7c2a01d46412eadc
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/convos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/convos/default.nix b/pkgs/applications/networking/irc/convos/default.nix
index 5d497fe5139c..8dd545494d17 100644
--- a/pkgs/applications/networking/irc/convos/default.nix
+++ b/pkgs/applications/networking/irc/convos/default.nix
@@ -6,13 +6,13 @@ with stdenv.lib;
 
 perlPackages.buildPerlPackage rec {
   pname = "convos";
-  version = "4.22";
+  version = "4.23";
 
   src = fetchFromGitHub rec {
     owner = "Nordaaker";
     repo = pname;
     rev = version;
-    sha256 = "0a5wq88ncbn7kwcw3z4wdl1wxmx5vq5a7crb1bvbvskgwwy8zfx8";
+    sha256 = "0py9dvqf67vhgdlx20jzwnh313ns1d29yiiqgijydyfj2lflyz12";
   };
 
   nativeBuildInputs = [ makeWrapper ]
