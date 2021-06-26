From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 19:44:23 +0000
Message-ID: <128189.rc659216333@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659205862@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659205862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659216333
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
> @@ -0,0 +1,174 @@
> [...]
> +            jetstream = {
> +              max_mem = "1G";
> +              max_file = "10G";
> +            };
> +          };
> +        '';
> +        description = ''
> +          Declarative Nats configuration. See https://docs.nats.io/nats-server/configuration

Yes, that is what I meant... I love clickable links. Can you please make it clickable... Sorry, will be more clear next time 😄
