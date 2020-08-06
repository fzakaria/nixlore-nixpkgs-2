From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pinnwand: init; steck: init at 0.5.0; nixos/tests/pinnwand: init
Date: Thu, 06 Aug 2020 10:55:02 +0000
Message-ID: <89444.rc466330765@nixpkgs.nixlore.dev>
In-Reply-To: <89444.rc451369689@nixpkgs.nixlore.dev>
References: <89444@nixpkgs.nixlore.dev> <89444.rc451369689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89444#discussion_r466330765
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pinnwand.nix b/nixos/modules/services/misc/pinnwand.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    config = mkOption {
> +      type = types.uniq types.attrs;
> +      description = ''
> +        Your <filename>pinnwand.toml</filename> as a Nix attribute set. Look up
> +        possible options in the <link xlink:href="https://github.com/supakeen/pinnwand/blob/master/pinnwand.toml-example">pinnwand.toml-example</link>.
> +      '';
> +      default = {

The values given are the default values and the config file is merged with the default config, so no option is lost.
