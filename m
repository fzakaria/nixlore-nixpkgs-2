From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _389-ds-base: 2.0.7 -> 2.0.11
Date: Sun, 12 Dec 2021 04:28:20 +0000
Message-ID: <150369.patch.feb6a2bb1cdb@nixpkgs.nixlore.dev>
In-Reply-To: <150369@nixpkgs.nixlore.dev>
References: <150369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150369/commits/feb6a2bb1cdb972d44956187d93336ef03897eb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ldap/389/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/ldap/389/default.nix b/pkgs/servers/ldap/389/default.nix
index aa46426142bd..deb42ca3662d 100644
--- a/pkgs/servers/ldap/389/default.nix
+++ b/pkgs/servers/ldap/389/default.nix
@@ -43,13 +43,13 @@
 
 stdenv.mkDerivation rec {
   pname = "389-ds-base";
-  version = "2.0.7";
+  version = "2.0.11";
 
   src = fetchFromGitHub {
     owner = "389ds";
     repo = pname;
     rev = "${pname}-${version}";
-    sha256 = "sha256-aM1qo+yHrCFespPWHv2f25ooqQVCIZGaZS43dY6kiC4=";
+    sha256 = "sha256-IYXupcIyjSegOkR3txoAoaNliOEiqXfp61b9Xsj9ZNs=";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config doxygen ];
