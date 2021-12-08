From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradioPackages.grnet: init for gr 3.8, 3.9
Date: Wed, 08 Dec 2021 16:52:03 +0000
Message-ID: <147847.rc765046229@nixpkgs.nixlore.dev>
In-Reply-To: <147847.patch.5bd4d4ac45c1@nixpkgs.nixlore.dev>
References: <147847@nixpkgs.nixlore.dev> <147847.patch.5bd4d4ac45c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147847#discussion_r765046229
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/grnet/default.nix b/pkgs/development/gnuradio-modules/grnet/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +      # https://github.com/ghostop14/gr-grnet/tree/maint-3.7
> +      name = "unstable-20190806";
> +      gitHash = "beb1cd75d006a982c0a9536e923800c5a0575451";
> +    };
> +    "3.8" = {
> +      # Last git revision from the `maint-3.8` branch:
> +      # https://github.com/ghostop14/gr-grnet/tree/maint-3.8
> +      name = "unstable-20201120";

Take care of the others as well.
