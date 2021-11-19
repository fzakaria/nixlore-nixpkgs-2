From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry-bemenu: init at 0.9.0
Date: Fri, 19 Nov 2021 12:40:40 +0000
Message-ID: <146613.rc753158684@nixpkgs.nixlore.dev>
In-Reply-To: <146613.patch.1389f383e9d8@nixpkgs.nixlore.dev>
References: <146613@nixpkgs.nixlore.dev> <146613.patch.1389f383e9d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146613#discussion_r753158684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry-bemenu/default.nix b/pkgs/tools/security/pinentry-bemenu/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "t-8ch";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-1hlPsPVkqVsx0yO2K1Sbq0A6FgE2Cra3LvfBsuqZjAM=";
> +  };
> +
> +  nativeBuildInputs =
> +    [ meson ninja pkg-config cmake libassuan libgpg-error popt bemenu ];

Please split nativeBuildInputs and buildInputs.
