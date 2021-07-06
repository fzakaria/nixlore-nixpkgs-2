From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvis-erlang: init at 1.0.1
Date: Tue, 06 Jul 2021 23:59:53 +0000
Message-ID: <129347.rc664948836@nixpkgs.nixlore.dev>
In-Reply-To: <129347.rc664163340@nixpkgs.nixlore.dev>
References: <129347@nixpkgs.nixlore.dev> <129347.rc664163340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129347#discussion_r664948836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/elvis-erlang/default.nix b/pkgs/development/beam-modules/elvis-erlang/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +        git
> +        nix-prefetch-git
> +        nix
> +        gnutar
> +        gzip
> +        (rebar3WithPlugins { globalPlugins = [ rebar3-nix ]; })
> +      ]
> +    }

https://github.com/NixOS/nixpkgs/blob/3ce1470717b9b0f772f6ff4441e7d3fabfabb047/doc/stdenv/stdenv.chapter.md#L283-L285

> My main concern with the #! approach is that a different version of nixpkgs would be used. In particular, rebar3-nix needs to be the right version.

The bot always uses a recent repo version of everything. Same can happen when you create the PR with a older git version.
