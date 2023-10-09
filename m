From: "Charlotte Van Petegem" <charlotte.vanpetegem@ugent.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywlroots: 0.16.5 -> 0.16.6
Date: Mon, 09 Oct 2023 07:24:44 +0000
Message-ID: <259931.patch.e4d2934eec80@nixpkgs.nixlore.dev>
In-Reply-To: <259931@nixpkgs.nixlore.dev>
References: <259931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259931/commits/e4d2934eec806317f67b40bdbd6d0a85563766fc
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/flacjacket/pywlroots/releases/tag/v0.16.6
---
 pkgs/development/python-modules/pywlroots/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywlroots/default.nix b/pkgs/development/python-modules/pywlroots/default.nix
index 78f64f1a3e5e..2350b14da054 100644
--- a/pkgs/development/python-modules/pywlroots/default.nix
+++ b/pkgs/development/python-modules/pywlroots/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "pywlroots";
-  version = "0.16.5";
+  version = "0.16.6";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-W43RCJektumgvO9K3K3mHR1BiyZXsHj4fN2EkGlJChQ=";
+    hash = "sha256-ITf1uALQ0ZJMeZ4wbC7VqEL9LdoK67vqRpXD6LTWjUE=";
   };
 
   nativeBuildInputs = [ pkg-config ];
