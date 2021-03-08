From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 08 Mar 2021 07:41:53 +0000
Message-ID: <112477.rc589222001@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc589188060@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc589188060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r589222001
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -79,6 +212,72 @@ mkShell {
> [...]
> -#### Building in a Shell (for Mix Projects) {#building-in-a-shell}
> +#### Elixir - Phoenix project
> +
> +Here is an example `shell.nix`.
> +
> +```shell.nix
> +# latest elixir version are only available on unstable
> +with import <nixpkgs-unstable> { };

I guess it makes sense to put it to just nixpkgs since by the time the doc is released, this should be available on stable.
