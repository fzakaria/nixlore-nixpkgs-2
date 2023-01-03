From: "Joao Sa" <me@joaomsa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wslu: 4.1.0 -> 4.1.1
Date: Tue, 03 Jan 2023 16:00:43 +0000
Message-ID: <208895.patch.52db84e050df@nixpkgs.nixlore.dev>
In-Reply-To: <208895@nixpkgs.nixlore.dev>
References: <208895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208895/commits/52db84e050dffa1703e5296f2e82988cce477f66
X-GitHub-Login: joaomsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/wslu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/system/wslu/default.nix b/pkgs/tools/system/wslu/default.nix
index 596c722bb3df..43e45884e2c2 100644
--- a/pkgs/tools/system/wslu/default.nix
+++ b/pkgs/tools/system/wslu/default.nix
@@ -5,16 +5,16 @@
 
 stdenv.mkDerivation rec {
   pname = "wslu";
-  version = "4.1.0";
+  version = "4.1.1";
 
   src = fetchFromGitHub {
     owner = "wslutilities";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-DlWI+rHj1vSJzJ8VJnUfoPH6t4LQhqxJgRKqz41fVmY=";
+    hash = "sha256-yhugh836BoSISbTu19ubLOrz5X31Opu5QtCR0DXrbWc=";
   };
 
-  makeFlags = [ "DESTDIR=$(out)" ];
+  makeFlags = [ "PREFIX=" "DESTDIR=$(out)" ];
 
   meta = with lib; {
     description = "A collection of utilities for Windows 10 Linux Subsystems";
