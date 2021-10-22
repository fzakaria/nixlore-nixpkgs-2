From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] znapzend: 0.20.0 -> 0.21.0
Date: Fri, 22 Oct 2021 17:02:11 +0000
Message-ID: <141042.rc734708531@nixpkgs.nixlore.dev>
In-Reply-To: <141042.patch.1d596c439e5d@nixpkgs.nixlore.dev>
References: <141042@nixpkgs.nixlore.dev> <141042.patch.1d596c439e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141042#discussion_r734708531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/znapzend/default.nix b/pkgs/tools/backup/znapzend/default.nix
> @@ -18,16 +18,16 @@ let
>        url = "mirror://cpan/authors/id/J/JB/JBERGER/${pname}-${version}.tar.gz";
>        sha256 = "19pih5x0ayxs2m8j29qwdpi6ky3w4ghv6vrmax3ix9r59hj6569b";
>      };
> -    propagatedBuildInputs = [ perlPackages.IOPipely Mojolicious-8-35 ];
> +    propagatedBuildInputs = [ perlPackages.IOPipely Mojolicious-8-73 ];

```suggestion
    propagatedBuildInputs = [ perlPackages.IOPipely Mojolicious' ];
```
