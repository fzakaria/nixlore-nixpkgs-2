From: "luiswirth" <luiswirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Sat, 29 Jul 2023 14:59:18 +0000
Message-ID: <179713.rc1278308969@nixpkgs.nixlore.dev>
In-Reply-To: <179713.rc1266447056@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev> <179713.rc1266447056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#discussion_r1278308969
X-GitHub-Login: luiswirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/openocd-rp2040/default.nix b/pkgs/development/embedded/openocd-rp2040/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "openocd-rp2040";
> +  version = "0.11.0";
> +  src = fetchgit {
> +    url = "https://github.com/raspberrypi/openocd";
> +    rev = "8e3c38f78730ce878ff81448bc3f6c1e6bb06e13";
> +    sha256 = "sha256-4pY4Kzad53mmnnJDLl2FBDuulUldIo1NcNYzZKSCZts=";
> +  };

I'm trying to get in touch with the maintainers. raspberrypi/openocd#83 Let's see if they know anything and if we can resolve this with them.
