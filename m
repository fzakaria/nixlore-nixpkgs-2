From: "David Nadlinger" <code@klickverbot.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.traitlets: 5.1.0 -> 5.1.1
Date: Thu, 23 Dec 2021 09:46:50 +0000
Message-ID: <151875.patch.edace2a74706@nixpkgs.nixlore.dev>
In-Reply-To: <151875@nixpkgs.nixlore.dev>
References: <151875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151875/commits/edace2a74706f26094b850c767010ec2f5a024c8
X-GitHub-Login: dnadlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This addresses Python 3.10 compatibility.
---
 pkgs/development/python-modules/traitlets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/traitlets/default.nix b/pkgs/development/python-modules/traitlets/default.nix
index 9c09a206f4d3..fffae40f5245 100644
--- a/pkgs/development/python-modules/traitlets/default.nix
+++ b/pkgs/development/python-modules/traitlets/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "traitlets";
-  version = "5.1.0";
+  version = "5.1.1";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "bd382d7ea181fbbcce157c133db9a829ce06edffe097bcf3ab945b435452b46d";
+    sha256 = "BZ9FbFp8HIK5jC6MeZ85ybgSj20NRpQe4RjarOnrcMc=";
   };
 
   checkInputs = [ glibcLocales pytest mock ];
