From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireguard: add option to set firewall mark and mtu
Date: Tue, 27 Sep 2022 15:16:42 +0000
Message-ID: <189176.rc981383078@nixpkgs.nixlore.dev>
In-Reply-To: <189176.patch.eb49174f7b3e@nixpkgs.nixlore.dev>
References: <189176@nixpkgs.nixlore.dev> <189176.patch.eb49174f7b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189176#discussion_r981383078
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -228,14 +257,15 @@ let
> [...]
> +          This is optional and is by default off, because most
> +          users will not need it. It represents, in seconds, between 1 and 65535
> +          inclusive, how often to send an authenticated empty packet to the peer,
> +          for the purpose of keeping a stateful firewall or NAT mapping valid
> +          persistently. For example, if the interface very rarely sends traffic,
> +          but it might at anytime receive traffic from a peer, and it is behind
> +          NAT, the interface might benefit from having a persistent keepalive
> +          interval of 25 seconds; however, most users will not need this.'';

The closing quotation is not consistent. Put it in the next line.
