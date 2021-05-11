From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRebar3: use `rebar3 bare compile`
Date: Tue, 11 May 2021 22:00:50 +0000
Message-ID: <122633.rc630568913@nixpkgs.nixlore.dev>
In-Reply-To: <122633.rc630560766@nixpkgs.nixlore.dev>
References: <122633@nixpkgs.nixlore.dev> <122633.rc630560766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122633#discussion_r630568913
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
> @@ -52,29 +49,19 @@ let
> [...]
> -      runHook postConfigure
> -    '';
> -
>      buildPhase = ''
>        runHook preBuild
> -      HOME=. rebar3 compile
> -      ${if compilePorts then ''
> -        HOME=. rebar3 pc compile

Thanks for the link to packages using `compilePorts`, that looks like a good starting point for testing this!
