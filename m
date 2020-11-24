From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.*: unbreak glirc/matterhorn/QuickCheck/etc
Date: Tue, 24 Nov 2020 14:17:21 +0000
Message-ID: <104770.rc529578008@nixpkgs.nixlore.dev>
In-Reply-To: <104770.patch.a3ccd726ecf0@nixpkgs.nixlore.dev>
References: <104770@nixpkgs.nixlore.dev> <104770.patch.a3ccd726ecf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104770#discussion_r529578008
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -324,6 +325,7 @@ self: super: {
>    http-link-header = dontCheck super.http-link-header; # non deterministic failure https://hydra.nixos.org/build/75041105
>    ihaskell = dontCheck super.ihaskell;
>    influxdb = dontCheck super.influxdb;
> +  irc-core = doJailbreak super.irc-core;

Could you report this upstream and link to the issue here in the code?

This is so that we have some way to track when the `doJailbreak` can be removed.
