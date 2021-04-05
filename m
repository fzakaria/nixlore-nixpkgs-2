From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 05 Apr 2021 03:31:58 +0000
Message-ID: <112477.rc606902222@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc606369507@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc606369507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r606902222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -52,15 +54,151 @@ Erlang.mk functions similarly to Rebar3, except we use `buildErlangMk` instead o
> [...]
> +`mixRelease` is used to make a release in the mix sense. Dependencies will need to be fetched with `fetchMixDeps` and passed to it.
> +
> +#### mixRelease - Elixir Phoenix example
> +
> +Here is how your `default.nix` file would look.
> +
> +```nix
> +with import <nixpkgs> { };

> Replace nixpkgs with nixos if you are on NixOS. If your default channel is called something different you should insert its name instead.

Something like the above I think should be okay.
