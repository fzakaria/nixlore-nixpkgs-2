From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tayga: init
Date: Mon, 31 Oct 2022 16:32:25 +0000
Message-ID: <195735.rc1009624532@nixpkgs.nixlore.dev>
In-Reply-To: <195735.rc1008962275@nixpkgs.nixlore.dev>
References: <195735@nixpkgs.nixlore.dev> <195735.rc1008962275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195735#discussion_r1009624532
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tayga.nix b/nixos/modules/services/networking/tayga.nix
> @@ -0,0 +1,196 @@
> [...]
> +        RestrictAddressFamilies = [
> +          "AF_INET"
> +          "AF_INET6"
> +          "AF_NETLINK"
> +        ];
> +        StateDirectory = "tayga";
> +        DynamicUser = mkIf config.networking.useNetworkd true;
> +        User = mkIf config.networking.useNetworkd "tayga";

thanks
