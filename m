From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Fri, 08 Oct 2021 17:48:49 +0000
Message-ID: <107056.rc725199237@nixpkgs.nixlore.dev>
In-Reply-To: <107056.rc724475147@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.rc724475147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r725199237
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,188 @@
> [...]
> +    szipSupport = enableSzip;
> +    inherit szip;
> +  };
> +  netcdf-custom = if netcdf-forced != null
> +  then netcdf-forced
> +  else netcdf.override {
> +    hdf5 = hdf5-custom;
> +  };

> This should be moved to override in top-level.

What do you mean?
