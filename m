From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ivpn: 3.10.15 -> 3.14.2
Date: Fri, 19 May 2023 09:39:07 +0000
Message-ID: <232801.patch.b55343bef627@nixpkgs.nixlore.dev>
In-Reply-To: <232801@nixpkgs.nixlore.dev>
References: <232801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232801/commits/b55343bef6279111bf86515cc206a50fe2273f05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ivpn/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/ivpn/default.nix b/pkgs/tools/networking/ivpn/default.nix
index f5df7e6c3845..b8b4861321a5 100644
--- a/pkgs/tools/networking/ivpn/default.nix
+++ b/pkgs/tools/networking/ivpn/default.nix
@@ -15,13 +15,13 @@
 
 builtins.mapAttrs (pname: attrs: buildGoModule (attrs // rec {
   inherit pname;
-  version = "3.10.15";
+  version = "3.14.2";
 
   src = fetchFromGitHub {
     owner = "ivpn";
     repo = "desktop-app";
     rev = "v${version}";
-    hash = "sha256-3yVRVM98tVjot3gIkUb/CDwmwKdOOBjBjzGL6htDtpk=";
+    hash = "sha256-zJB/G/Yt+bw54j6agq+QG3xQKQPo+MJhizB4JLNsGBc=";
   };
 
   ldflags = [
@@ -45,7 +45,7 @@ builtins.mapAttrs (pname: attrs: buildGoModule (attrs // rec {
 })) {
   ivpn = {
     modRoot = "cli";
-    vendorHash = "sha256-T49AE3SUmdP3Tu9Sp5C/QryKDto/NzEqRuUQ3+aJFL0=";
+    vendorHash = "sha256-S+QffV3TCjFL840zVJyI/fItDJueuBNjaxVlEFC4pxY=";
   };
   ivpn-service = {
     modRoot = "daemon";
