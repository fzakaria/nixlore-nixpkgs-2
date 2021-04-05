From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/greetd: Add greetd module
Date: Mon, 05 Apr 2021 04:24:42 +0000
Message-ID: <118294.rc606911833@nixpkgs.nixlore.dev>
In-Reply-To: <118294.rc606663519@nixpkgs.nixlore.dev>
References: <118294@nixpkgs.nixlore.dev> <118294.rc606663519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118294#discussion_r606911833
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
> @@ -0,0 +1,105 @@
> [...]
> +      type = types.int;
> +      default = 1;
> +      description = ''
> +        The virtual console (tty) that greetd should use. This option also disables getty on that tty.
> +      '';
> +    };
> +
> +    restart = mkOption {

I guess that wasn't phrased well, I just wanted to ask for feedback on leaving the option :)
Anyway, I'm happy with the current version. Adding the default reduces the chance for accidental insecure deployments.
