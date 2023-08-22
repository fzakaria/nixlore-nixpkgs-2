From: "Giorgio Gallo" <giorgio.gallo@bitnic.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotemplate: 3.7.4 -> 3.7.5
Date: Tue, 22 Aug 2023 16:42:57 +0000
Message-ID: <250790.patch.dc3b773f22e8@nixpkgs.nixlore.dev>
In-Reply-To: <250790@nixpkgs.nixlore.dev>
References: <250790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250790/commits/dc3b773f22e8f951f178dde3b0cd6db8b046c33c
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gotemplate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/gotemplate/default.nix b/pkgs/development/tools/gotemplate/default.nix
index ad2fb2eccc409..706fa7312d54d 100644
--- a/pkgs/development/tools/gotemplate/default.nix
+++ b/pkgs/development/tools/gotemplate/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "gotemplate";
-  version = "3.7.4";
+  version = "3.7.5";
 
   src = fetchFromGitHub {
     owner = "coveooss";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-vARW8afqkcope5EcqCFju/cF6LsdEYvt3fKHEXRbmXM=";
+    hash = "sha256-BMZyq7fa57WaE0cSkGjHWxtEnbC7vEy+kLaHDoI/KZU=";
   };
 
   vendorHash = "sha256-uRB3atrJ+A1/xXvgmkyM/AKN+9VKSIDvsnPIdtsc3vc=";
