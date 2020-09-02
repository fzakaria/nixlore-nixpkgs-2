From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Wed, 02 Sep 2020 12:42:15 +0000
Message-ID: <95194.rc482037174@nixpkgs.nixlore.dev>
In-Reply-To: <95194.patch.b03c5061789a@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev> <95194.patch.b03c5061789a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#discussion_r482037174
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -21,6 +21,7 @@ let
>      src = ./nixos-install.sh;
>      nix = config.nix.package.out;
>      path = makeBinPath [ nixos-enter ];
> +    nixFlakes = pkgs.nixFlakes + "/bin/nix";

We can replace `nixFlakes` by `nixUnstable` now.
