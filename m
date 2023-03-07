From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard add endpointFile option
Date: Tue, 07 Mar 2023 14:41:10 +0000
Message-ID: <219618.rc1127971771@nixpkgs.nixlore.dev>
In-Reply-To: <219618.patch.4bd0d3528756@nixpkgs.nixlore.dev>
References: <219618@nixpkgs.nixlore.dev> <219618.patch.4bd0d3528756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219618#discussion_r1127971771
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -223,7 +223,30 @@ let
>          type = with types; nullOr str;
>          description = lib.mdDoc ''
>            Endpoint IP or hostname of the peer, followed by a colon,
> -          and then a port number of the peer.
> +          and then a port number of the peer. Mutually excludive with

excludive -> exclusive
