From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iptables: 1.8.7 -> 1.8.8
Date: Mon, 06 Jun 2022 12:42:31 +0000
Message-ID: <173114.rc890109476@nixpkgs.nixlore.dev>
In-Reply-To: <173114.rc890071169@nixpkgs.nixlore.dev>
References: <173114@nixpkgs.nixlore.dev> <173114.rc890071169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173114#discussion_r890109476
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iptables/default.nix b/pkgs/os-specific/linux/iptables/default.nix
> @@ -1,19 +1,35 @@
>  { lib, stdenv, fetchurl, pkg-config, pruneLibtoolFiles, flex, bison
>  , libmnl, libnetfilter_conntrack, libnfnetlink, libnftnl, libpcap
>  , nftablesCompat ? true
> +, fetchpatch
>  }:
>  
>  with lib;

fetchpatch is used
