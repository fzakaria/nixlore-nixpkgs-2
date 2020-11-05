From: "Sam Sartor" <me@samsartor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evdi: v1.7.0 -> v1.8.0
Date: Thu, 05 Nov 2020 07:47:59 +0000
Message-ID: <102873.patch.fbd7ceb0a7c3@nixpkgs.nixlore.dev>
In-Reply-To: <102873@nixpkgs.nixlore.dev>
References: <102873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102873/commits/fbd7ceb0a7c3090abb07bd96b94d0749e1a7db34
X-GitHub-Login: samsartor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/evdi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
index 119ba22ca264..a3cda9280c7a 100644
--- a/pkgs/os-specific/linux/evdi/default.nix
+++ b/pkgs/os-specific/linux/evdi/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "evdi";
-  version = "unstable-20200416";
+  version = "unstable-20200731";
 
   src = fetchFromGitHub {
     owner = "DisplayLink";
     repo = pname;
-    rev = "dc595db636845aef39490496bc075f6bf067106c";
-    sha256 = "1yrny6jj9403z0rxbd3nxf49xc4w0rfpl7xsq03pq32pb3vlbqw7";
+    rev = "1e6bf705cb21efb3272cc488d5b7caee69413f28";
+    sha256 = "0r902j54pbcl1cb1gbwqrdkr4klgak98rd5nvxx0nrcymy91pn32";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
