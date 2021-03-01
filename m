From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.jaraco-classes: add pythonNamespace back
Date: Mon, 01 Mar 2021 16:50:29 +0000
Message-ID: <114764.patch.2ba8e78dd629@nixpkgs.nixlore.dev>
In-Reply-To: <114764@nixpkgs.nixlore.dev>
References: <114764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114764/commits/2ba8e78dd629bd273dbef95759f30c6072d9d68f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/114639#discussion_r584802038
---
 pkgs/development/python-modules/jaraco_classes/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jaraco_classes/default.nix b/pkgs/development/python-modules/jaraco_classes/default.nix
index b6d264d2b0a8..9054f1f109c5 100644
--- a/pkgs/development/python-modules/jaraco_classes/default.nix
+++ b/pkgs/development/python-modules/jaraco_classes/default.nix
@@ -16,6 +16,8 @@ buildPythonPackage rec {
     sha256 = "0wzrcsxi9gb65inayg0drm08iaw37jm1lqxhz3860i6pwjh503pr";
   };
 
+  pythonNamespaces = [ "jaraco" ];
+
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
   nativeBuildInputs = [ setuptools_scm toml ];
