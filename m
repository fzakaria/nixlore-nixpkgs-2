From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.hatchling: 0.25.0 -> 1.0.0
Date: Fri, 20 May 2022 07:35:50 +0000
Message-ID: <173450.rc877833352@nixpkgs.nixlore.dev>
In-Reply-To: <173450.rc875512400@nixpkgs.nixlore.dev>
References: <173450@nixpkgs.nixlore.dev> <173450.rc875512400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173450#discussion_r877833352
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
> @@ -15,21 +15,21 @@
> [...]
>  buildPythonPackage {
>    inherit pname version;
>    format = "pyproject";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-k/bjZvGaOjZshVr6w3Jb7XaC1dAOlIaraFQKCth2ZII=";
> +    hash = "d235a5fa8aff89e8d9d6d4033594aa4c3bc00ec5e31d3e80c153bfcf951b4f98";

```patch
diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
index 6385b32a48c..ece07781e6b 100644
--- a/pkgs/development/python-modules/hatchling/default.nix
+++ b/pkgs/development/python-modules/hatchling/default.nix
@@ -21,7 +21,7 @@
 
 let
   pname = "hatchling";
-  version = "0.25.0";
+  version = "1.1.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -29,7 +29,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-k/bjZvGaOjZshVr6w3Jb7XaC1dAOlIaraFQKCth2ZII=";
+    hash = "sha256-rKZ8K4RnVELBWTbvTWQ91USDfYPnU8O9uGEXfaFmkbk=";
   };
 
   # listed in backend/src/hatchling/ouroboros.py
```
