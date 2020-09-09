From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: Download Alpine image instead of relying on external source
Date: Wed, 09 Sep 2020 18:01:26 +0000
Message-ID: <97550.rc485813014@nixpkgs.nixlore.dev>
In-Reply-To: <97550.patch.183d9abdafbf@nixpkgs.nixlore.dev>
References: <97550@nixpkgs.nixlore.dev> <97550.patch.183d9abdafbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97550#discussion_r485813014
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lxd.nix b/nixos/tests/lxd.nix
> @@ -6,15 +6,14 @@ let
> [...]
>    # I've chosen to import Alpine Linux, because its image is turbo-tiny and,
>    # generally, sufficient for our tests.
> -
>    alpine-meta = pkgs.fetchurl {
> -    url = "https://uk.images.linuxcontainers.org/images/alpine/3.11/i386/default/20200608_13:00/lxd.tar.xz";
> -    sha256 = "1hkvaj3rr333zmx1759njy435lps33gl4ks8zfm7m4nqvipm26a0";
> +    url = "https://tarballs.nixos.org/alpine/3.12/lxd.tar.xz";
> +    sha256 = "sha256-1tcKaO9lOkvqfmG/7FMbfAEToAuFy2YMewS8ysBKuLA=";

```suggestion
    hash = "sha256-1tcKaO9lOkvqfmG/7FMbfAEToAuFy2YMewS8ysBKuLA=";
```
