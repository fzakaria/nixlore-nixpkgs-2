From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rott: init at 1.1.2
Date: Wed, 28 Jul 2021 20:52:10 +0000
Message-ID: <131864.rc678643595@nixpkgs.nixlore.dev>
In-Reply-To: <131864.rc678636172@nixpkgs.nixlore.dev>
References: <131864@nixpkgs.nixlore.dev> <131864.rc678636172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131864#discussion_r678643595
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rott/default.nix b/pkgs/games/rott/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  version = "1.1.2";
> +
> +  src = fetchurl {
> +    url = "https://icculus.org/rott/releases/${pname}-${version}.tar.gz";
> +    sha256 = "1zr7v5dv2iqx40gzxbg8mhac7fxz3kqf28y6ysxv1xhjqgl1c98h";
> +  };
> +
> +  buildInputs = [ SDL SDL_mixer copyDesktopItems ];

ah good catch, I just fixed it
