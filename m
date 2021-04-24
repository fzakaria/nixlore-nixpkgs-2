From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Infnoise: init at master
Date: Sat, 24 Apr 2021 05:41:35 +0000
Message-ID: <119081.rc619593358@nixpkgs.nixlore.dev>
In-Reply-To: <119081.patch.dca0aec9b820@nixpkgs.nixlore.dev>
References: <119081@nixpkgs.nixlore.dev> <119081.patch.dca0aec9b820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119081#discussion_r619593358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/infnoise/default.nix b/pkgs/misc/drivers/infnoise/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    homepage = "https://github.com/13-37-org/infnoise";
> +    description = "Driver for the Infinite Noise TRNG";
> +    longDescription = ''
> +      The Infinite Noise TRNG is a USB key hardware true random number generator.
> +      It can either provide rng for userland applications, or provide rng for the OS entropy.
> +      Add the following to your system configuration for plug and play support, adding to the OS entropy:
> +      systemd.packages = [ pkgs.infnoise ];
> +      services.udev.packages = [ pkgs.infnoise ];

We could add a package module for this.
