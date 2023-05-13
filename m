From: "sgoudham" <sgoudham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glow: 1.5.0 -> 1.5.1
Date: Sat, 13 May 2023 18:31:32 +0000
Message-ID: <231713.patch.c4223a9c1f50@nixpkgs.nixlore.dev>
In-Reply-To: <231713@nixpkgs.nixlore.dev>
References: <231713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231713/commits/c4223a9c1f50171a7ef61715915a1bdd52df6551
X-GitHub-Login: sgoudham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/glow/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/glow/default.nix b/pkgs/applications/editors/glow/default.nix
index 5472b28b62b9..48628521fee2 100644
--- a/pkgs/applications/editors/glow/default.nix
+++ b/pkgs/applications/editors/glow/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "glow";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "glow";
     rev = "v${version}";
-    sha256 = "sha256-CI0S9XJtJQClpQvI6iSb5rcHafEUwr2V6+Fq560lRfM=";
+    sha256 = "sha256-12UziCf3BO1z+W02slNCCvXhIkvZuVgXk++BdHG3gDI=";
   };
 
-  vendorHash = "sha256-2QrHBbhJ04r/vPK2m8J2KZSFrREDCc18tlKd7evghBc=";
+  vendorHash = "sha256-AnItZMWCvFg2ZBxschKaCKYeRZjoedTqbZKMS1uaYUE=";
 
   doCheck = false;
 
