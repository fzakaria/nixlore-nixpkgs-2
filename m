From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Thu, 21 Oct 2021 11:34:33 +0000
Message-ID: <142301.rc733584932@nixpkgs.nixlore.dev>
In-Reply-To: <142301.patch.62c932713560@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev> <142301.patch.62c932713560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#discussion_r733584932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/liquidctl/default.nix b/pkgs/development/python-modules/liquidctl/default.nix
> @@ -30,9 +30,13 @@ buildPythonPackage rec {
>      docopt
>      hidapi
>      pyusb
> -    smbus-cffi
>      i2c-tools
>      colorlog
> +    smbus-cffi

```suggestion
```
