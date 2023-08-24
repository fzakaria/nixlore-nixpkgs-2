From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.mypy-protobuf: 3.4.0 -> 3.5.0
Date: Thu, 24 Aug 2023 01:42:26 +0000
Message-ID: <250852.rc1303695814@nixpkgs.nixlore.dev>
In-Reply-To: <250852.patch.a9bbb44bed87@nixpkgs.nixlore.dev>
References: <250852@nixpkgs.nixlore.dev> <250852.patch.a9bbb44bed87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250852#discussion_r1303695814
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy-protobuf/default.nix b/pkgs/development/python-modules/mypy-protobuf/default.nix
> @@ -10,14 +10,14 @@
>  
>  buildPythonPackage rec {
>    pname = "mypy-protobuf";
> -  version = "3.4.0";
> +  version = "3.5.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.8";
```
https://github.com/nipunn1313/mypy-protobuf/blob/17c22141f3f45a181f5c310e929881bffb38146c/setup.cfg#L20
