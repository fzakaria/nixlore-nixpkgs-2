From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard add endpointFile option
Date: Tue, 07 Mar 2023 19:26:40 +0000
Message-ID: <219618.rc1128449734@nixpkgs.nixlore.dev>
In-Reply-To: <219618.rc1127980568@nixpkgs.nixlore.dev>
References: <219618@nixpkgs.nixlore.dev> <219618.rc1127980568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219618#discussion_r1128449734
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wireguard/default.nix b/nixos/tests/wireguard/default.nix
> @@ -13,6 +13,7 @@ let
>      wg-quick = callTest ./wg-quick.nix;
>      wg-quick-nftables = args: callTest ./wg-quick.nix ({ nftables = true; } // args);
>      generated = callTest ./generated.nix;
> +    file-config = callTest ./file-config.nix;

Oh, I did not notice you test other *File options. Feel free to mark this as resolved.
