From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1-systemd: Implement job scripts
Date: Mon, 04 Apr 2022 12:47:17 +0000
Message-ID: <167153.rc841697751@nixpkgs.nixlore.dev>
In-Reply-To: <167153.rc841690534@nixpkgs.nixlore.dev>
References: <167153@nixpkgs.nixlore.dev> <167153.rc841690534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167153#discussion_r841697751
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -94,131 +94,133 @@ in rec {
>  
>    };
>  
> -  commonUnitOptions = { options = (sharedOptions // {
> +  commonUnitOptions = {
> +    options = (sharedOptions // {

I was trying that and: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/networkd.nix#L1737
