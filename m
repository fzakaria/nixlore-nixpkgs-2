From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraria: open ports in the firewall
Date: Thu, 20 May 2021 12:06:12 +0000
Message-ID: <123786.rc636039028@nixpkgs.nixlore.dev>
In-Reply-To: <123786.rc636026945@nixpkgs.nixlore.dev>
References: <123786@nixpkgs.nixlore.dev> <123786.rc636026945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123786#discussion_r636039028
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/terraria.nix b/nixos/modules/services/games/terraria.nix
> @@ -111,6 +111,13 @@ in
>          default     = false;
>          description = "Disables automatic Universal Plug and Play.";
>        };
> +
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = true;

Fixed.
