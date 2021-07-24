From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sof-firmware: 1.7 -> 1.8
Date: Sat, 24 Jul 2021 09:30:55 +0000
Message-ID: <130884.rc675975560@nixpkgs.nixlore.dev>
In-Reply-To: <130884.rc674536174@nixpkgs.nixlore.dev>
References: <130884@nixpkgs.nixlore.dev> <130884.rc674536174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130884#discussion_r675975560
X-GitHub-Login: evenbrenden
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

IMO using the install script is a nice practice, but I think it's fine to merge this PR as is.

As for the tools, I'm really not sure if we should add them, just noticed them now. Either way that could be done in a separate PR.
