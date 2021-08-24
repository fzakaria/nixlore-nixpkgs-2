From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Tue, 24 Aug 2021 22:27:49 +0000
Message-ID: <106574.rc695259553@nixpkgs.nixlore.dev>
In-Reply-To: <106574.rc540345825@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.rc540345825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r695259553
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -222,6 +222,20 @@ in rec {
>      }).config.system.build.amazonImage)
>  
>    );
> +  amazonImageZfs = forMatchingSystems [ "x86_64-linux" "aarch64-linux" ] (system:

Confirmed.
