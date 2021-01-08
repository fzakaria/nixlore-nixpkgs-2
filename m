From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] profiteur: jailbreak and un-break
Date: Fri, 08 Jan 2021 11:43:37 +0000
Message-ID: <108452.rc553897631@nixpkgs.nixlore.dev>
In-Reply-To: <108452.rc552061022@nixpkgs.nixlore.dev>
References: <108452@nixpkgs.nixlore.dev> <108452.rc552061022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108452#discussion_r553897631
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1552,4 +1552,7 @@ self: super: {
>    servant-client      = doJailbreak super.servant-client;
>    servant-client-core = doJailbreak super.servant-client-core;
>  
> +  # overly strict dependency on aeson
> +  profiteur = doJailbreak (super.profiteur);

https://github.com/jaspervdj/profiteur/issues/33
the gentoo folks beat me to it!
