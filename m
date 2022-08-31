From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/*: (maybe) finish description markdown conversion
Date: Wed, 31 Aug 2022 13:47:44 +0000
Message-ID: <188993.rc959610021@nixpkgs.nixlore.dev>
In-Reply-To: <188993.patch.1013069f5212@nixpkgs.nixlore.dev>
References: <188993@nixpkgs.nixlore.dev> <188993.patch.1013069f5212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188993#discussion_r959610021
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -21,14 +21,15 @@ in
>            Note that if you have Docker enabled you will not be able to use
>            nftables without intervention. Docker uses iptables internally to
>            setup NAT for containers. This module disables the ip_tables kernel
> -          module, however Docker automatically loads the module. Please see [1]
> +          module, however Docker automatically loads the module. Please see \[1\]

Maybe use regular links like `<https://github.com/NixOS/nixpkgs/issues/24318#issuecomment-289216273>`?
