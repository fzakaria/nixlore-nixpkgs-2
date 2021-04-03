From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/greetd: Add greetd module
Date: Sat, 03 Apr 2021 20:18:08 +0000
Message-ID: <118294.rc606706230@nixpkgs.nixlore.dev>
In-Reply-To: <118294.rc606663519@nixpkgs.nixlore.dev>
References: <118294@nixpkgs.nixlore.dev> <118294.rc606663519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118294#discussion_r606706230
X-GitHub-Login: aanderse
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

I was really asking a question, not implying the answer... hence any solution, including the original, is an acceptable solution to me.

😄
