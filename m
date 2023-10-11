From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geopard: init at 1.4.0
Date: Wed, 11 Oct 2023 15:34:10 +0000
Message-ID: <260205.rc1355250552@nixpkgs.nixlore.dev>
In-Reply-To: <260205.patch.4b6b3e35122c@nixpkgs.nixlore.dev>
References: <260205@nixpkgs.nixlore.dev> <260205.patch.4b6b3e35122c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260205#discussion_r1355250552
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geopard/package.nix b/pkgs/by-name/ge/geopard/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    cargo
> +    rustc
> +    rustPlatform.cargoSetupHook
> +  ];
> +
> +  buildInputs = [
> +    meson
> +    ninja

I rarely see `meson` or `ninja` in `buildInputs`. Could you check if they are needed here?
