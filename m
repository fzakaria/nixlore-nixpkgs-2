From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Sun, 23 Aug 2020 23:32:31 +0000
Message-ID: <95369.rc475281507@nixpkgs.nixlore.dev>
In-Reply-To: <95369.rc475149226@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.rc475149226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r475281507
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

It is needed because the problem is with base on GHC 8.10
