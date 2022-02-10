From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Replace transfig with fig2dev
Date: Thu, 10 Feb 2022 14:51:12 +0000
Message-ID: <156420.c1035011646@nixpkgs.nixlore.dev>
In-Reply-To: <156420@nixpkgs.nixlore.dev>
References: <156420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156420#issuecomment-1035011646
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is this:
> 
> ```
> ++ nix-env -f /nix/store/9wvzqbggrn9zcnpds8hdmpi7xvirpfi3-source --show-trace --argstr system aarch64-darwin --arg config '{ allowAliases = false; }' --option experimental-features no-url-literals -qa --drv-path --system-filter '*' --system --option build-users-group ''
> error: anonymous function at /nix/store/9wvzqbggrn9zcnpds8hdmpi7xvirpfi3-source/pkgs/development/tools/parsing/ragel/default.nix:1:1 called without required argument 'transfig'
> ```
> 
> You need to update `ragel` dependency.

I'm confused, `transfig = fig2dev` in `aliases.nix`  works differently from in `all-packages.nix`?

How should I move `transfig = fig2dev` to aliases.nix properly? @SuperSandro2000
