From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 11 Feb 2021 23:04:10 +0000
Message-ID: <112477.rc574886693@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc574688042@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc574688042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r574886693
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -79,6 +124,72 @@ mkShell {
>  }
>  ```
>  
> -#### Building in a Shell (for Mix Projects) {#building-in-a-shell}
> +#### Elixir - Phoenix project
> +
> +Here is an example shell.nix

I'm thinking i should have a look at @cw789 's repo on nix_elixir_demo, he has a lot of stuff in there relating to shell and making the environment work.
https://github.com/cw789/elixir_nix_example
I agree with you, it would be way better to define a shell that can be passed through.
