From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 11 Feb 2021 22:58:57 +0000
Message-ID: <112477.rc574884450@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc574683361@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc574683361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r574884450
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -1,100 +1,70 @@
> [...]
> +        export HEX_HOME="$TMPDIR/hex"
> +        export MIX_HOME="$TMPDIR/mix"
> +        export MIX_DEPS_PATH="$TMPDIR/deps"
>  
> +        # Rebar
> +        # the api with `mix local.rebar rebar path` makes a copy of the binary
> +        export MIX_REBAR "${rebar}/bin/rebar"
> +        export MIX_REBAR3 "${rebar3}/bin/rebar3"

you're right, I pushed a little too late last night. Let me fix that real quick so that at least it's testable. I'll take care of the other comments afterwards. Thanks a lot for all the comments! Super helpful!
