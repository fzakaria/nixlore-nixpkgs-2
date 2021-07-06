From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvis-erlang: init at 1.0.1
Date: Tue, 06 Jul 2021 00:16:58 +0000
Message-ID: <129347.rc664163340@nixpkgs.nixlore.dev>
In-Reply-To: <129347.patch.0d798e6a9366@nixpkgs.nixlore.dev>
References: <129347@nixpkgs.nixlore.dev> <129347.patch.0d798e6a9366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129347#discussion_r664163340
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

I think this could be simplified by using nix-shell.
