From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/botamusique: init
Date: Mon, 03 May 2021 22:41:40 +0000
Message-ID: <121626.rc625411830@nixpkgs.nixlore.dev>
In-Reply-To: <121626.rc625392880@nixpkgs.nixlore.dev>
References: <121626@nixpkgs.nixlore.dev> <121626.rc625392880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121626#discussion_r625411830
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/botamusique.nix b/nixos/modules/services/audio/botamusique.nix
> @@ -0,0 +1,120 @@
> [...]
> +        host = lib.mkDefault cfg.host;
> +        port = lib.mkDefault cfg.port;
> +        channel = lib.mkDefault cfg.channel;
> +      };
> +      bot = {
> +        username = lib.mkDefault cfg.username;
> +        comment = lib.mkDefault cfg.comment;
> +      };

Does that mean I will loose the toplevel options? Or do I use their value in the default of the nested freeform option? Is there a good example module that you know of?

I don't understand how this relates to popular options mentioned in RFC42 part 2: https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2-1
