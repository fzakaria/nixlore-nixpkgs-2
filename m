From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nebula: add basic module
Date: Sat, 27 Mar 2021 17:39:46 +0000
Message-ID: <111518.rc602765082@nixpkgs.nixlore.dev>
In-Reply-To: <111518.patch.064e0af80b57@nixpkgs.nixlore.dev>
References: <111518@nixpkgs.nixlore.dev> <111518.patch.064e0af80b57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518#discussion_r602765082
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nebula.nix b/nixos/tests/nebula.nix
> @@ -0,0 +1,196 @@
> [...]
> +
> +    # node2 can ping node3 now that node3 pinged it first
> +    node2.succeed("ping -c3 10.0.100.3")
> +    # node4 can ping node2 if node2 pings it first
> +    node2.succeed("ping -c3 10.0.100.4")
> +    node4.succeed("ping -c3 10.0.100.2")
> +  '';
> +})

Awesome test.
