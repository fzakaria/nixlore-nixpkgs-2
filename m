From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] profiteur: jailbreak and un-break
Date: Wed, 06 Jan 2021 00:10:34 +0000
Message-ID: <108452.rc552274819@nixpkgs.nixlore.dev>
In-Reply-To: <108452.rc552061022@nixpkgs.nixlore.dev>
References: <108452@nixpkgs.nixlore.dev> <108452.rc552061022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108452#discussion_r552274819
X-GitHub-Login: cdepillabout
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

I'm sorry @cleverca22, I should have pointed this out in my review yesterday as well.

If there is an upstream issue/pr for this, please link it here in a comment.  If not, please create one and link it here.

This is so that the nixpkgs maintainers can track when these uses of `doJailbreak` are no longer necessary.

--------------

@sternenseemann Thanks for pointing this out.
