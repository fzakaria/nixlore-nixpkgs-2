From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bepasty: 0.5.0 -> 1.0.0
Date: Wed, 16 Jun 2021 20:46:53 +0000
Message-ID: <116429.rc653038508@nixpkgs.nixlore.dev>
In-Reply-To: <116429.patch.f3cd00858294@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev> <116429.patch.f3cd00858294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429#discussion_r653038508
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xstatic-asciinema-player/default.nix b/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "xstatic-asciinema-player";
> +  version = "2.6.1.1";
> +
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "c80e960b4ebb4adf360e6e92b5a08a756ad106198d7a6b307ad20ef22a1d7dcc";
> +  };

```patch
diff --git a/pkgs/development/python-modules/xstatic-asciinema-player/default.nix b/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
index e281f67387a..7605a2aabf5 100644
--- a/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
+++ b/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
@@ -6,7 +6,8 @@ buildPythonPackage rec {
 
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "XStatic-asciinema-player";
+    inherit version;
     sha256 = "c80e960b4ebb4adf360e6e92b5a08a756ad106198d7a6b307ad20ef22a1d7dcc";
   };
```
