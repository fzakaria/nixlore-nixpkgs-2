From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] surelog: update to 1.37
Date: Mon, 16 May 2022 04:46:27 +0000
Message-ID: <173225.patch.a3b780cf97cc@nixpkgs.nixlore.dev>
In-Reply-To: <173225@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225/commits/a3b780cf97cc81108a6fd97066069d8c0378e74a
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/surelog/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
index ab82fe9f7480..438a874c4a4e 100644
--- a/pkgs/applications/science/logic/surelog/default.nix
+++ b/pkgs/applications/science/logic/surelog/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "surelog";
-  version = "v1.36";
+  version = "1.37";
 
   src = fetchFromGitHub {
     owner = "chipsalliance";
     repo = pname;
-    rev = version;
-    hash = "sha256-gMxpnSsJTXmg2VU7mQcw1J40OuqW6oo9/sGplLgV0ho=";
+    rev = "v${version}";
+    hash = "sha256-QYak0kWiL7C05zQmDd7Jl3a00rp4rMx0DJtd0K6lCII=";
     fetchSubmodules = true;
   };
 
