From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sleek-grub-theme: init at unstable-2022-06-04
Date: Sun, 10 Sep 2023 12:04:26 +0000
Message-ID: <254329.rc1320757286@nixpkgs.nixlore.dev>
In-Reply-To: <254329.rc1320741880@nixpkgs.nixlore.dev>
References: <254329@nixpkgs.nixlore.dev> <254329.rc1320741880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254329#discussion_r1320757286
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sleek-grub-theme/package.nix b/pkgs/by-name/sl/sleek-grub-theme/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "sleek--themes";
> +    rev = "981326a8e35985dc23f1b066fdbe66ff09df2371";
> +    hash = "sha256-yD4JuoFGTXE/aI76EtP4rEWCc5UdFGi7Ojys6Yp8Z58=";
> +  });
> +
> +  banner = "Grub Bootloader"; # can override to your own banner
> +
> +  style = "white"; # can override to "white" / "dark" / "orange" / "bigSur"

Now using `stdenv.mkDerivation (finalAttrs: { ... })` instead of `rec` to solve the `overrideAttrs` issue
