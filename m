From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: prepare tests for formatters
Date: Thu, 23 Jun 2022 23:36:01 +0000
Message-ID: <161703.rc905586052@nixpkgs.nixlore.dev>
In-Reply-To: <161703.patch.2a9691e0c00a@nixpkgs.nixlore.dev>
References: <161703@nixpkgs.nixlore.dev> <161703.patch.2a9691e0c00a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161703#discussion_r905586052
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-vrf.nix b/nixos/tests/systemd-networkd-vrf.nix
> @@ -159,23 +159,18 @@ in {
> [...]
> -    broadcast 192.168.2.0 dev eth2 proto kernel scope link src 192.168.2.1 
> -    192.168.2.0/24 dev eth2 proto kernel scope link src 192.168.2.1 
> -    local 192.168.2.1 dev eth2 proto kernel scope host src 192.168.2.1 
> +    192.168.2.0/24 dev eth2 proto kernel scope link src 192.168.2.1\x20
> +    local 192.168.2.1 dev eth2 proto kernel scope host src 192.168.2.1\x20
>      broadcast 192.168.2.255 dev eth2 proto kernel scope link src 192.168.2.1
>      """.strip()
>      # editorconfig-checker-enable

Should have removed this line as well.
