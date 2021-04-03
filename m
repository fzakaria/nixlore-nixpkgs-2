From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/greetd: Add greetd module
Date: Sat, 03 Apr 2021 19:05:42 +0000
Message-ID: <118294.rc606699020@nixpkgs.nixlore.dev>
In-Reply-To: <118294.rc606663519@nixpkgs.nixlore.dev>
References: <118294@nixpkgs.nixlore.dev> <118294.rc606663519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118294#discussion_r606699020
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

I like the general idea but dislike the hidden behavior, so I left the `restart`-option in to preserve the documentation but set it's default accordingly. Is that an acceptable solution?
