From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/botamusique: init
Date: Tue, 04 May 2021 11:49:42 +0000
Message-ID: <121626.rc625715359@nixpkgs.nixlore.dev>
In-Reply-To: <121626.rc625392880@nixpkgs.nixlore.dev>
References: <121626@nixpkgs.nixlore.dev> <121626.rc625392880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121626#discussion_r625715359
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

That sounds like it breaks discoverability big time.

Oh, I see they still appear in search.nixos.org. What happened to the popular options thought? Have enable + five more options and be set for most use cases.
