From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.napalm: 3.3.1 -> 3.4.1
Date: Thu, 12 May 2022 13:33:01 +0000
Message-ID: <172621.rc871387039@nixpkgs.nixlore.dev>
In-Reply-To: <172621.patch.aa61d40652db@nixpkgs.nixlore.dev>
References: <172621@nixpkgs.nixlore.dev> <172621.patch.aa61d40652db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172621#discussion_r871387039
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napalm/default.nix b/pkgs/development/python-modules/napalm/default.nix
> @@ -1,23 +1,38 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "napalm";
> -  version = "3.3.1";
> -  format = "setuptools";
> -
> -  disabled = pythonOlder "3.6" || pythonAtLeast "3.9";
> +  version = "3.4.1";

```suggestion
  version = "3.4.1";
  format = "setuptools";
  
  disabled = pythonOlder "3.7";
```
