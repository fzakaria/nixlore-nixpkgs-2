From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam/buildMix: pass on custom nativeBuildInputs
Date: Tue, 08 Jun 2021 02:13:47 +0000
Message-ID: <126061.rc647059763@nixpkgs.nixlore.dev>
In-Reply-To: <126061.rc646992096@nixpkgs.nixlore.dev>
References: <126061@nixpkgs.nixlore.dev> <126061.rc646992096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126061#discussion_r647059763
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -37,7 +38,8 @@ let
>        addToSearchPath ERL_LIBS "$1/lib/erlang/lib"
>      '';
>  
> -    nativeBuildInputs = [ elixir hex ];
> +    buildInputs = buildInputs ++ [ ];

I see, thanks!
