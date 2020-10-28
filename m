From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update tmux-resurrect and tmux-continuum
Date: Wed, 28 Oct 2020 22:06:54 +0000
Message-ID: <101971.rc513790633@nixpkgs.nixlore.dev>
In-Reply-To: <101971.patch.90fd158c7998@nixpkgs.nixlore.dev>
References: <101971@nixpkgs.nixlore.dev> <101971.patch.90fd158c7998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101971#discussion_r513790633
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -70,8 +70,8 @@ in rec {
> [...]
>        owner = "tmux-plugins";
>        repo = "tmux-continuum";
> -      rev = "1531b3770a7cf7373d15fedd239c5331b99342d1";
> -      sha256 = "1w3f7gzvv1k25yfr6d1snr2z88p8f87cahrbaslmyphdxpy0fa4m";
> +      rev = "26eb5ffce0b559d682b9f98c8d4b6c370ecb639b";
> +      sha256 = "1z4zx15y0lbkrjapzszg8mhb86i5p3ark71vsl3a3pwb7cx8c3fa";
>      };
>      dependencies = [ resurrect ];

:medal_sports: Bonus point to complete the `meta` section of this package ([example](https://github.com/nixos/nixpkgs/blob/39e62d5d6e26668a818fdbdae46c4f571447f4e5/pkgs/tools/misc/tmux/default.nix#L57-L79)).

Most importantly the following attributes (you can add yourself as a maintainer :tada:)
```
homepage
description
license
platforms
maintainers
```
