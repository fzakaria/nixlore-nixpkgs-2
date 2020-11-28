From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: init 0.96.0
Date: Sat, 28 Nov 2020 18:43:16 +0000
Message-ID: <98234.rc532092952@nixpkgs.nixlore.dev>
In-Reply-To: <98234.rc532086621@nixpkgs.nixlore.dev>
References: <98234@nixpkgs.nixlore.dev> <98234.rc532086621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98234#discussion_r532092952
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/n8n.nix b/nixos/tests/n8n.nix
> @@ -0,0 +1,25 @@
> [...]
> +    { pkgs, ... }:
> +    {
> +      services.n8n = {
> +        enable = true;
> +      };
> +    };
> +
> +  testScript = ''

I'm not familiar with this software or what it does, hence have nothing of value to say here... so we'll leave it at that 😄
