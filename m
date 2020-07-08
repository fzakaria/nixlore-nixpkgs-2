From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pinnwand: init; steck: init at 0.5.0; nixos/tests/pinnwand: init
Date: Wed, 08 Jul 2020 08:24:02 +0000
Message-ID: <89444.rc451369689@nixpkgs.nixlore.dev>
In-Reply-To: <89444.patch.8774b9090daa@nixpkgs.nixlore.dev>
References: <89444@nixpkgs.nixlore.dev> <89444.patch.8774b9090daa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89444#discussion_r451369689
X-GitHub-Login: aanderse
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

By setting the default here won't all values get wiped out if the user provides any value?
