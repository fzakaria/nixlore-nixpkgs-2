From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 11 Feb 2021 17:26:12 +0000
Message-ID: <112477.rc574688042@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r574688042
X-GitHub-Login: minijackson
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

Is there any way of automating the creation of a nix shell for Elixir projects? Obviously this would be asking for another PR for however wishing to do so, but this seem quite useful, and I think some things can be automated, like setting mix-related variables. Can't this use `passthru.env`?
