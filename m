From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add module for maddy
Date: Fri, 17 Sep 2021 12:45:55 +0000
Message-ID: <137260.rc711024741@nixpkgs.nixlore.dev>
In-Reply-To: <137260.patch.ecd88f91a0aa@nixpkgs.nixlore.dev>
References: <137260@nixpkgs.nixlore.dev> <137260.patch.ecd88f91a0aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137260#discussion_r711024741
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -0,0 +1,229 @@
> [...]
> +          Define list of allowed domains.
> +        '';
> +      };
> +      config = mkOption {
> +        type = with types; nullOr lines;
> +        default = defaultConfig;
> +        description = ''
> +          Default minimal server config without TLS encryption for testing

Not actually a description of the option, but of the default value of said option
