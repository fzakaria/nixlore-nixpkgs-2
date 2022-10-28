From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 28 Oct 2022 20:38:35 +0000
Message-ID: <192548.rc1008455984@nixpkgs.nixlore.dev>
In-Reply-To: <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r1008455984
X-GitHub-Login: fingolfin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -61,13 +64,23 @@ in
> [...]
>    # https://www.gap-system.org/Releases/
> -  version = "4.11.1";
> +  version = "4.12.0";
>  
>    src = fetchurl {
>      url = "https://github.com/gap-system/gap/releases/download/v${version}/gap-${version}.tar.gz";
> -    sha256 = "sha256-ZjXF2n2CdV+DOUhrnKwzdm9YcS8pfoI0+6QIGJAuowQ=";
> +    sha256 = "sha256-YAXQwDFv6IA9hGgfML5k6s6DqVQvl19cs97frdQ5GEk=";

```suggestion
    sha256 = "sha256-+evvEe4xshDONuPHCWB0K04lMoK71ScK3JMkJzySsBY=";
```
