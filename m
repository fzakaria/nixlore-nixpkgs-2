From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: apply patch to fix incompatibilites with python 3.8
Date: Thu, 06 Aug 2020 22:42:05 +0000
Message-ID: <94692.rc466723953@nixpkgs.nixlore.dev>
In-Reply-To: <94692.patch.d55276d7c6c7@nixpkgs.nixlore.dev>
References: <94692@nixpkgs.nixlore.dev> <94692.patch.d55276d7c6c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94692#discussion_r466723953
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -190,6 +190,11 @@ in pythonPackages.buildPythonApplication rec {
>        url = "https://github.com/beetbox/beets/commit/d43d54e21cde97f57f19486925ab56b419254cc8.patch";
>        sha256 = "13n2gzmcgfi0m2ycl2r1hpczgksplnkc3y6b66vg57rx5y8nnv5c";
>      })
> +
> +    # Fixes 548 tests due to breaking changes to the ast module
> +    # https://github.com/beetbox/beets/pull/3621
> +    # Can be dropped after 1.4.9
> +    ./compatibility-with-breaking-changes-to-the-ast-modul.patch

```suggestion
    ./compatibility-with-breaking-changes-to-the-ast-module.patch
```
