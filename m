From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Thu, 07 Oct 2021 19:19:55 +0000
Message-ID: <107056.rc724465514@nixpkgs.nixlore.dev>
In-Reply-To: <107056.rc721652500@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.rc721652500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r724465514
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,188 @@
> [...]
> +, enableHDF4 ? true
> +, hdf4
> +  # netcdf with mpiSupport=true
> +  # depends on hdf5 with usev110Api=true
> +  # If you want them all,
> +  # uncouple the hdf5 used by gnudatalanguage and that used by netcdf
> +  # by overriding `hdf5-forced` and `netcdf-forced`.
> +  # Do so at your own risk.

I also trust your judgment regarding the v1.10 specification decision. The PR seems pretty ready to me overall.
