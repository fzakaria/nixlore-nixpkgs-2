From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/factorio: add openFirewall option
Date: Tue, 24 Nov 2020 20:21:10 +0000
Message-ID: <103821.rc529854428@nixpkgs.nixlore.dev>
In-Reply-To: <103821.rc529065315@nixpkgs.nixlore.dev>
References: <103821@nixpkgs.nixlore.dev> <103821.rc529065315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103821#discussion_r529854428
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -49,8 +49,13 @@ in
> [...]
>            The port to which the service should bind.
> -
> -          This option will also open up the UDP port in the firewall configuration.
> +        '';
> +      };
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = true;

Yeah that makes sense.
