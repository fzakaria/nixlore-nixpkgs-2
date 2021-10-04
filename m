From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Mon, 04 Oct 2021 16:59:19 +0000
Message-ID: <107056.rc721550297@nixpkgs.nixlore.dev>
In-Reply-To: <107056.rc721294180@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.rc721294180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r721550297
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,183 @@
> [...]
> +, szip
> +, enableHDF4 ? true
> +, hdf4
> +, hdf4-custom ? (hdf4.override {
> +    uselibtirpc = enableLibtirpc;
> +    szipSupport = enableSzip;
> +    inherit szip;
> +  })

I added `hdf5-forced` and `netcdf-forced` to enable force-overriding while keeping the `enable*` options.
