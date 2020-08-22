From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Sat, 22 Aug 2020 23:55:22 +0000
Message-ID: <95369.rc475150499@nixpkgs.nixlore.dev>
In-Reply-To: <95369.rc475149698@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.rc475149698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r475150499
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1445,6 +1445,39 @@ self: super: {
> [...]
> +
> +  Spock-core = dontCheck self.Spock-core;
> + 
> +  stm-containers = dontCheck self.stm-containers;
> +
> +  stm-hamt = doJailbreak self.stm-hamt;
> +
> +  monoidal-containers = doJailbreak self.monoidal-containers;

Thanks for all this detailed feedback, I'll apply it.

I have another Haskell tool that I really want to package for the 20.09 release that rhymes with *belisk and this is great practice.
