From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: init at 1.0.0
Date: Wed, 07 Jul 2021 17:56:34 +0000
Message-ID: <129387.rc665592085@nixpkgs.nixlore.dev>
In-Reply-To: <129387.rc664957717@nixpkgs.nixlore.dev>
References: <129387@nixpkgs.nixlore.dev> <129387.rc664957717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129387#discussion_r665592085
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  # Fixes error on a deprecated declaration
> +  NIX_CFLAGS_COMPILE = [ "-Wno-error=deprecated-declarations" ];
> +
> +  meta = with lib; {
> +    description = "An open source camera stack and framework for Linux, Android, and ChromeOS";
> +    homepage = "https://libcamera.org";
> +    license = licenses.bsd2;

Sorry, a mistake on my part. I've fixed this.
