From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Fri, 15 Jan 2021 10:34:28 +0000
Message-ID: <109393.rc558217958@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc557813132@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc557813132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r558217958
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee.nix b/nixos/modules/services/networking/bee.nix
> @@ -0,0 +1,166 @@
> [...]
> +        defaultConfigFile = pkgs.writeText "bee.yaml" ''
> +## Bee configuration - https://swarm-gateways.net/bzz:/docs.swarm.eth/docs/installation/configuration
> +##
> +## Bee under NixOS is configured using Nix . This is a
> +## generated file that will be overwritten, DO NOT EDIT.
> +
> +## HTTP API listen address (default ":1633")
> +# api-addr: :1633

the service file part is very much WIP. the reason i have pushed this draft PR is to ask for help on how i can try/test it, because the relevant part seems to be bitrotten in the manual.
