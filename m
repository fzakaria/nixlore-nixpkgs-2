From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.latex2mathml: 3.75.2 -> 3.75.3
Date: Thu, 27 Apr 2023 18:20:55 +0000
Message-ID: <228576.patch.288edda34e2d@nixpkgs.nixlore.dev>
In-Reply-To: <228576@nixpkgs.nixlore.dev>
References: <228576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228576/commits/288edda34e2de148c6cfb5b46993deda570ec161
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/latex2mathml/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/latex2mathml/default.nix b/pkgs/development/python-modules/latex2mathml/default.nix
index 8737f0ef31da..572038eb3149 100644
--- a/pkgs/development/python-modules/latex2mathml/default.nix
+++ b/pkgs/development/python-modules/latex2mathml/default.nix
@@ -11,15 +11,15 @@
 
 buildPythonPackage rec {
   pname = "latex2mathml";
-  version = "3.75.2";
+  version = "3.75.3";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "roniemartinez";
     repo = pname;
     rev = version;
-    hash = "sha256-i/F1B/Rndg66tiKok1PDMK/rT5c2e8upnQrMSCTUzpU=";
+    hash = "sha256-i1OJ6hmF04cdDOG1gfyseCJu+e0LEr1I3UwLXbdQJqQ=";
   };
 
   format = "pyproject";
