From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/*: more option docs conversions
Date: Thu, 04 Aug 2022 12:52:13 +0000
Message-ID: <185056.rc937743383@nixpkgs.nixlore.dev>
In-Reply-To: <185056.patch.61e93df18919@nixpkgs.nixlore.dev>
References: <185056@nixpkgs.nixlore.dev> <185056.patch.61e93df18919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185056#discussion_r937743383
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1904,11 +1904,11 @@ in
> [...]
> -        description = ''
> +        description = lib.mdDoc ''
>            Extra command-line arguments to pass to systemd-networkd-wait-online.
> -          These also affect per-interface <literal>systemd-network-wait-online@</literal> services.
> +          These also affect per-interface `systemd-network-wait-online@` services.
> 
> -          See <link xlink:href="https://www.freedesktop.org/software/systemd/man/systemd-networkd-wait-online.service.html"><citerefentry><refentrytitle>systemd-networkd-wait-online.service</refentrytitle><manvolnum>8</manvolnum></citerefentry></link> for all available options.
> +          See [{manpage}`systemd-networkd-wait-online.service(8)`](https://www.freedesktop.org/software/systemd/man/systemd-networkd-wait-online.service.html) for all available options.

We will want to add this to man link map instead later.
