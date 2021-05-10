From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mix2nix support
Date: Mon, 10 May 2021 05:23:10 +0000
Message-ID: <122415.rc629055637@nixpkgs.nixlore.dev>
In-Reply-To: <122415.patch.60b498f1d676@nixpkgs.nixlore.dev>
References: <122415@nixpkgs.nixlore.dev> <122415.patch.60b498f1d676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122415#discussion_r629055637
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-bootstrap b/pkgs/development/beam-modules/mix-bootstrap
> @@ -0,0 +1,108 @@
> [...]
> +%%% * that all dependencies have been added to the ERL_LIBS
> +%%%   Environment Variable
> +
> +-record(data, {version
> +              , erl_libs
> +              , root
> +              , name}).
> +-define(LOCAL_HEX_REGISTRY, "registry.ets").

I'm pretty sure this can be removed. It looks like it was used in an earlier version of this script.
