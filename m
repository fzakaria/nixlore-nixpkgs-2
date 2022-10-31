From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosstool-ng: init at 1.25.0
Date: Mon, 31 Oct 2022 21:10:46 +0000
Message-ID: <198738.rc1009875631@nixpkgs.nixlore.dev>
In-Reply-To: <198738.patch.6c3c521d8030@nixpkgs.nixlore.dev>
References: <198738@nixpkgs.nixlore.dev> <198738.patch.6c3c521d8030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198738#discussion_r1009875631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crosstool-ng/toolchains.nix b/pkgs/development/compilers/crosstool-ng/toolchains.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +      cp -r prefix $out
> +    '';
> +
> +    nativeBuildInputs = [ crosstool-ng ];
> +
> +    # Fix error: '-Wformat-security' when building gcc
> +    hardeningDisable = [ "format" ];

meta is missing
