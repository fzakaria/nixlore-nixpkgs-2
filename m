From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Thu, 17 Jun 2021 09:53:57 +0000
Message-ID: <116274.rc653412338@nixpkgs.nixlore.dev>
In-Reply-To: <116274.rc653363133@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev> <116274.rc653363133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274#discussion_r653412338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uutils-coreutils/default.nix b/pkgs/tools/misc/uutils-coreutils/default.nix
> @@ -7,29 +7,26 @@
> [...]
> -      --replace uutils coreutils
> -  '';
> -
>    cargoDeps = rustPlatform.fetchCargoTarball {
>      inherit src;
>      name = "${pname}-${version}";
> -    hash = "sha256-92BHPSVIPZLn399AcaJJjRq2WkxzDm8knKN3FIdAxAA=";
> +    hash = "sha256-M3v2Gurj+zjV4Vx9jK51bADH9gh7ZyZ1FOncWkUOwCE=";

The unstable updater has some problem and always produces the wrong vendorSha.
