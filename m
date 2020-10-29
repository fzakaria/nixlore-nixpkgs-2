From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicorn(-emu): 1.0.2-rc4 -> 1.0.2
Date: Thu, 29 Oct 2020 19:04:14 +0000
Message-ID: <102085.rc514499242@nixpkgs.nixlore.dev>
In-Reply-To: <102085.patch.345f1d11d3f8@nixpkgs.nixlore.dev>
References: <102085@nixpkgs.nixlore.dev> <102085.patch.345f1d11d3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102085#discussion_r514499242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1649,7 +1649,9 @@ in
>    candle = libsForQt5.callPackage ../applications/misc/candle { };
>  
>    capstone = callPackage ../development/libraries/capstone { };
> -  unicorn-emu = callPackage ../development/libraries/unicorn-emu { };
> +
> +  unicorn = callPackage ../development/libraries/unicorn { };
> +  unicorn-emu = unicorn;

Please move that to ``pkgs/top-level/aliases.nix``.
