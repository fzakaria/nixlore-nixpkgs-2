From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: make module conform with rfc42 and upstream (0.17.1) config.
Date: Mon, 05 Dec 2022 10:01:02 +0000
Message-ID: <203938.rc1039383161@nixpkgs.nixlore.dev>
In-Reply-To: <203938.rc1038627283@nixpkgs.nixlore.dev>
References: <203938@nixpkgs.nixlore.dev> <203938.rc1038627283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203938#discussion_r1039383161
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/headscale.nix b/nixos/tests/headscale.nix
> @@ -0,0 +1,17 @@
> [...]
> +  meta.maintainers = with lib.maintainers; [ misterio77 ];
> +
> +  nodes.machine = { ... }: {
> +    services.headscale.enable = true;
> +    environment.systemPackages = [ pkgs.headscale ];
> +  };
> +
> +  testScript = ''

Yes its great!, I did not even know about this!
