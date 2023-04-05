From: "Simon Schoeters" <b2282e9d-46e8-4ec4-946a-b6ad84078b1c@astil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] Update notation
Date: Wed, 05 Apr 2023 19:16:20 +0000
Message-ID: <224858.patch.51053a9a9be5@nixpkgs.nixlore.dev>
In-Reply-To: <224858@nixpkgs.nixlore.dev>
References: <224858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224858/commits/51053a9a9be537c36a6be1078bbdb30f49638706
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/scalingo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/scalingo/default.nix b/pkgs/development/tools/scalingo/default.nix
index bf13e4c1f854..e5dc59a758fa 100644
--- a/pkgs/development/tools/scalingo/default.nix
+++ b/pkgs/development/tools/scalingo/default.nix
@@ -8,12 +8,12 @@ buildGoModule rec {
     owner = pname;
     repo = "cli";
     rev = version;
-    sha256 = "sha256-xBf+LIwlpauJd/0xJIQdfEa0rxph3BJPuMY4+0s+Bb4=";
+    hash = "sha256-xBf+LIwlpauJd/0xJIQdfEa0rxph3BJPuMY4+0s+Bb4=";
   };
 
   vendorHash = null;
 
-  preConfigure = ''
+  preCheck = ''
     export HOME=$TMPDIR
   '';
 
