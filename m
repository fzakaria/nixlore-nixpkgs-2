From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] sigal: 2.1 -> 2.1.1
Date: Sun, 24 May 2020 08:54:04 +0000
Message-ID: <88759.patch.f403758faccf@nixpkgs.nixlore.dev>
In-Reply-To: <88759@nixpkgs.nixlore.dev>
References: <88759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88759/commits/f403758faccf9d2a4072073cca7fae79055c536d
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/misc/sigal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/sigal/default.nix b/pkgs/applications/misc/sigal/default.nix
index 4e99aaf3adce..0505261eef5b 100644
--- a/pkgs/applications/misc/sigal/default.nix
+++ b/pkgs/applications/misc/sigal/default.nix
@@ -1,12 +1,12 @@
 { lib, python3Packages, pythonAtLeast, ffmpeg }:
 
 python3Packages.buildPythonApplication rec {
-  version = "2.1";
+  version = "2.1.1";
   pname   = "sigal";
 
   src = python3Packages.fetchPypi {
     inherit version pname;
-    sha256 = "1ddjijpdg0hk8xzqsgnxicivscyh9lz9cxikkxi8yr9hw2wgwjnm";
+    sha256 = "0l07p457svznirz7qllgyl3qbhiisv7klhz7cbdw6417hxf9bih8";
   };
 
   disabled = python3Packages.pythonAtLeast "3.6.0";
