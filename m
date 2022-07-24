From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd-coredump: improve disabled state
Date: Sun, 24 Jul 2022 16:14:17 +0000
Message-ID: <182577.rc928280750@nixpkgs.nixlore.dev>
In-Reply-To: <182577.rc928279891@nixpkgs.nixlore.dev>
References: <182577@nixpkgs.nixlore.dev> <182577.rc928279891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182577#discussion_r928280750
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-coredump.nix b/nixos/tests/systemd-coredump.nix
> @@ -0,0 +1,16 @@
> [...]
> +  };
> +
> +  nodes.machine = { pkgs, lib, ... }: { };
> +
> +  testScript = ''
> +    machine.wait_for_unit("multi-user.target")
> +
> +    machine.wait_for_unit("systemd-coredump.socket")

Sure. I'll give that a shot.
