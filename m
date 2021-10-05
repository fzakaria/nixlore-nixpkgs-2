From: "Jan Christoph Ebersbach" <jan-christoph.ebersbach@identinet.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/networking/telepresence/default.nix
Date: Tue, 05 Oct 2021 08:02:49 +0000
Message-ID: <140580.patch.fb0c1c231fce@nixpkgs.nixlore.dev>
In-Reply-To: <140580@nixpkgs.nixlore.dev>
References: <140580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140580/commits/fb0c1c231fce80e06906cdb87de596da52d14925
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/telepresence/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
index a53711622da8..090357fa6e61 100644
--- a/pkgs/tools/networking/telepresence/default.nix
+++ b/pkgs/tools/networking/telepresence/default.nix
@@ -4,8 +4,8 @@
 
 let
   sshuttle-telepresence = lib.overrideDerivation sshuttle (p: {
-        postInstall = "mv $out/bin/sshuttle $out/bin/sshuttle-telepresence";
-      });
+    postInstall = "mv $out/bin/sshuttle $out/bin/sshuttle-telepresence";
+  });
 in pythonPackages.buildPythonPackage rec {
   pname = "telepresence";
   version = "0.109";
