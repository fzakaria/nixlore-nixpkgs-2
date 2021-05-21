From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solanum: init
Date: Fri, 21 May 2021 11:33:28 +0000
Message-ID: <123828.rc636847564@nixpkgs.nixlore.dev>
In-Reply-To: <123828.rc636845683@nixpkgs.nixlore.dev>
References: <123828@nixpkgs.nixlore.dev> <123828.rc636845683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123828#discussion_r636847564
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/solanum.nix b/nixos/modules/services/networking/solanum.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  options = {
> +
> +    services.solanum = {
> +
> +      enable = mkEnableOption "Solanum IRC daemon";
> +
> +      config = mkOption {

In the long run a structured config would be nice to have, but it is quite some more work to get that going, since we don't have a formatter for that.

https://github.com/solanum-ircd/solanum/blob/main/doc/ircd.conf.example
