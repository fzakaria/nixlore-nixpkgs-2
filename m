From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ivpn-service: 3.10.15 -> 3.14.17
Date: Sun, 13 Aug 2023 03:41:43 +0000
Message-ID: <248824.patch.f3ca3caedcfe@nixpkgs.nixlore.dev>
In-Reply-To: <248824@nixpkgs.nixlore.dev>
References: <248824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248824/commits/f3ca3caedcfe94d153dff8bfff859d88c2d5fe1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ivpn/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/ivpn/default.nix b/pkgs/tools/networking/ivpn/default.nix
index cdc3035e57a6..ff78784d2e03 100644
--- a/pkgs/tools/networking/ivpn/default.nix
+++ b/pkgs/tools/networking/ivpn/default.nix
@@ -15,13 +15,13 @@
 
 builtins.mapAttrs (pname: attrs: buildGoModule (attrs // rec {
   inherit pname;
-  version = "3.10.15";
+  version = "3.14.17";
 
   src = fetchFromGitHub {
     owner = "ivpn";
     repo = "desktop-app";
     rev = "v${version}";
-    hash = "sha256-3yVRVM98tVjot3gIkUb/CDwmwKdOOBjBjzGL6htDtpk=";
+    hash = "sha256-CL2dgyGJRZGwh466nsRJJ4lvcxgd7JYO+gM0LswWgrE=";
   };
 
   ldflags = [
@@ -50,7 +50,7 @@ builtins.mapAttrs (pname: attrs: buildGoModule (attrs // rec {
   };
   ivpn-service = {
     modRoot = "daemon";
-    vendorHash = "sha256-9Rk6ruMpyWtQe+90kw4F8OLq7/JcDSrG6ufkfcrS4W8=";
+    vendorHash = "sha256-IErgqHTXHEo/8qxUjILxqTSbP8+Q8yYSalpjdOZLTrw=";
     nativeBuildInputs = [ makeWrapper ];
     buildInputs = [ wirelesstools ];
 
