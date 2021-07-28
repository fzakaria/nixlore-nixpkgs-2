From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Wed, 28 Jul 2021 12:34:55 +0000
Message-ID: <125979.rc678257824@nixpkgs.nixlore.dev>
In-Reply-To: <125979.rc678207911@nixpkgs.nixlore.dev>
References: <125979@nixpkgs.nixlore.dev> <125979.rc678207911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979#discussion_r678257824
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -986,18 +994,52 @@ def subtest(name: str) -> Iterator[None]:
> [...]
> +        action=EnvDefault,
> +        envvar="startScripts",
> +        nargs="*",
> +        help="start scripts for participating virtual machines",
> +    )
> +    arg_parser.add_argument(
> +        "--vlans",
> +        metavat="VLAN",

ok, [fixed](https://github.com/NixOS/nixpkgs/compare/d7d294e9d0cfc13fb54f32e7b6956a6a43589304..1fd7d960bc9d562263e9ed8820925137999e8a18)
