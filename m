From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 22 Mar 2021 00:27:43 +0000
Message-ID: <112477.rc598364525@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r598364525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -52,15 +54,153 @@ Erlang.mk functions similarly to Rebar3, except we use `buildErlangMk` instead o
> [...]
> -Mix functions similarly to Rebar3, except we use `buildMix` instead of `buildRebar3`.
> +`mixRelease` is used to make a release in the mix sense. Dependencies will need to be fetched with `fetchMixDeps` and passed to it.
> +
> +#### releaseMix - Elixir Phoenix example
> +
> +Here is how your `default.nix` file would look.
> +
> +```default.nix

```suggestion
```nix
```
