From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.afdko: 3.9.0 -> 3.9.2
Date: Wed, 11 Jan 2023 16:54:53 +0000
Message-ID: <210181.rc1067234124@nixpkgs.nixlore.dev>
In-Reply-To: <210181.r1244273172@nixpkgs.nixlore.dev>
References: <210181@nixpkgs.nixlore.dev> <210181.r1244273172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210181#discussion_r1067234124
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fonttools/default.nix b/pkgs/development/python-modules/fonttools/default.nix
> @@ -24,15 +24,15 @@
>  
>  buildPythonPackage rec {
>    pname = "fonttools";
> -  version = "4.34.4";
> +  version = "4.38.0";

```suggestion
  version = "4.38.0";
  format = "setuptools";
```

Add explicit format.
