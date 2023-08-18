From: "magnouvean" <c6af1d08-d039-472f-b890-6eaf2e96e961@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ferdium: 6.4.0 -> 6.4.1
Date: Fri, 18 Aug 2023 17:22:45 +0000
Message-ID: <249996.patch.30bb59839ff2@nixpkgs.nixlore.dev>
In-Reply-To: <249996@nixpkgs.nixlore.dev>
References: <249996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249996/commits/30bb59839ff26aa294378e3f5ecec811fbe90f4e
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/ferdium/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/ferdium/default.nix b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
index 22148e9d71a6..c9c275817020 100644
--- a/pkgs/applications/networking/instant-messengers/ferdium/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
@@ -3,17 +3,17 @@
 mkFranzDerivation rec {
   pname = "ferdium";
   name = "Ferdium";
-  version = "6.4.0";
+  version = "6.4.1";
   src = fetchurl {
     url = "https://github.com/ferdium/ferdium-app/releases/download/v${version}/Ferdium-linux-${version}-amd64.deb";
-    sha256 = "sha256-zIGtGmCtQn26rxDsZfPKUZAFnBaWYRhfVJdazPyZ/g0=";
+    hash = "sha256-Oai5z6/CE/R2rH9LBVhY7eaKpF8eIIYI+3vjJPbq+rw=";
   };
 
   extraBuildInputs = [ xorg.libxshmfence ];
 
   passthru = {
     updateScript = nix-update-script {
-      extraArgs = [ "--override-filename" ./default.nix  ];
+      extraArgs = [ "--override-filename" ./default.nix ];
     };
   };
 
