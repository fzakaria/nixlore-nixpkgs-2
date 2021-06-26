From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 19:02:54 +0000
Message-ID: <128189.rc659212427@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659205627@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659205627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659212427
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
> @@ -0,0 +1,174 @@
> [...]
> +        example = 4222;
> +        type = types.int;
> +        description = ''
> +          Port on which to listen.
> +        '';
> +      };
> +
> +      dataDir = mkOption {

Sounds good. Might be worth mentioning here... unless that is obvious to users of this software.
