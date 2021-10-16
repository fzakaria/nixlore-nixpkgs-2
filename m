From: "inkpot-monkey" <inkpot-monkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Sat, 16 Oct 2021 17:25:47 +0000
Message-ID: <140994.rc730290207@nixpkgs.nixlore.dev>
In-Reply-To: <140994.rc730122447@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.rc730122447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r730290207
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
> @@ -13,9 +14,9 @@ stdenv.mkDerivation rec {
>    version = "1.0.0";
>    pname = "nftables";
>  
> -  src = fetchurl {
> +  src = fetchzip {

Same as for iptables
