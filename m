From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sof-firmware: 1.7 -> 1.8
Date: Mon, 26 Jul 2021 14:10:18 +0000
Message-ID: <130884.rc676640156@nixpkgs.nixlore.dev>
In-Reply-To: <130884.rc674536174@nixpkgs.nixlore.dev>
References: <130884@nixpkgs.nixlore.dev> <130884.rc674536174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130884#discussion_r676640156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/sof-firmware/default.nix b/pkgs/os-specific/linux/firmware/sof-firmware/default.nix
> @@ -3,18 +3,19 @@
> [...]
> -    sha256 = "sha256-Z0Z4HLsIIuW8E1kFNhAECmzj1HkJVfbEw13B8V7PZLk=";
> +    sha256 = "sha256-NPbzDXZoZVWriV3klemX59ACnAlb357A5V/GbmzshyA=";
>    };
>  
>    dontFixup = true; # binaries must not be stripped or patchelfed
>  
>    installPhase = ''
> +    cd v${version}.x

For copying two files the script is quite big and uses rsync which we don't need.
