From: "IndeedNotJames" <git@indeednotjames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vultr-cli: 2.15.0 -> 2.16.2
Date: Wed, 05 Apr 2023 16:19:39 +0000
Message-ID: <224840.patch.b29b7e2bd5b3@nixpkgs.nixlore.dev>
In-Reply-To: <224840@nixpkgs.nixlore.dev>
References: <224840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224840/commits/b29b7e2bd5b3007fa5056c141dc68542787a8459
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(v2.16.0 and v2.16.1 have no changelogs for whatever reason)
https://github.com/vultr/vultr-cli/releases/tag/v2.16.2
https://github.com/vultr/vultr-cli/releases/tag/v2.15.1
https://github.com/vultr/vultr-cli/blob/75ad0c5b13fb59d239fecb56cf4178cca3d7750f/CHANGELOG.md
diff: https://github.com/vultr/vultr-cli/compare/v2.15.0...v2.16.2
---
 pkgs/development/tools/vultr-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/vultr-cli/default.nix b/pkgs/development/tools/vultr-cli/default.nix
index e8a0762a0758..6de040eb5f41 100644
--- a/pkgs/development/tools/vultr-cli/default.nix
+++ b/pkgs/development/tools/vultr-cli/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "vultr-cli";
-  version = "2.15.0";
+  version = "2.16.2";
 
   src = fetchFromGitHub {
     owner = "vultr";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-F2ZC8JC0PYY4u2to+QzQr2z2+tqOkx59lz8EHqqPotY=";
+    hash = "sha256-TugONG98MC1+B9kDLH9xeMmD41fHNV8VCWWWtOdlwys=";
   };
 
-  vendorSha256 = null;
+  vendorHash = "sha256-P4xr7zVTwBRVoPxtKn3FNV7Vp6lI4uWdTJyXwex8Fe4=";
 
   doCheck = false;
 
