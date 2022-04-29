From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.24.1 -> 1.24.2
Date: Fri, 29 Apr 2022 09:05:47 +0000
Message-ID: <170872.rc861618335@nixpkgs.nixlore.dev>
In-Reply-To: <170872.rc861598407@nixpkgs.nixlore.dev>
References: <170872@nixpkgs.nixlore.dev> <170872.rc861598407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170872#discussion_r861618335
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -35,6 +34,6 @@ buildGoModule rec {
>      homepage = "https://tailscale.com";
>      description = "The node agent for Tailscale, a mesh VPN built on WireGuard";
>      license = licenses.bsd3;
> -    maintainers = with maintainers; [ danderson mbaillie twitchyliquid64 ];
> +    maintainers = with maintainers; [ danderson mbaillie twitchyliquid64 jk ];

Tailscale is pretty handy so im happy to keep it updated.

I also keep an eye on headscale :)
