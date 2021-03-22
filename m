From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Mon, 22 Mar 2021 00:30:52 +0000
Message-ID: <101454.rc598365024@nixpkgs.nixlore.dev>
In-Reply-To: <101454.patch.fe7cb7e29f0b@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.patch.fe7cb7e29f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r598365024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/meson64-tools/default.nix b/pkgs/misc/meson64-tools/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  '';
> +
> +  makeFlags = [ "PREFIX=$(out)/bin" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/angerman/meson64-tools";
> +    description = "Tools for Amlogic Meson ARM64 platforms";
> +    maintainers = with maintainers; [ aarapov ];

Missing license.
