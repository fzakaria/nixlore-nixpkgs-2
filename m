From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: make module conform with rfc42 and upstream (0.17.1) config.
Date: Fri, 02 Dec 2022 23:41:53 +0000
Message-ID: <203938.rc1038627283@nixpkgs.nixlore.dev>
In-Reply-To: <203938.patch.571780384a43@nixpkgs.nixlore.dev>
References: <203938@nixpkgs.nixlore.dev> <203938.patch.571780384a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203938#discussion_r1038627283
X-GitHub-Login: ghuntley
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

Thank you for adding these tests.
