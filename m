From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sat, 06 Aug 2022 17:44:28 +0000
Message-ID: <183717.rc939555327@nixpkgs.nixlore.dev>
In-Reply-To: <183717.rc939529473@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.rc939529473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r939555327
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libnss-mysql/default.nix b/pkgs/os-specific/linux/libnss-mysql/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "saknopper";
> +    repo = "libnss-mysql";
> +    rev = "v${version}";
> +    sha256 = "1fhsswa3h2nkhjkyjxxqnj07rlx6bmfvd8j521snimx2jba8h0d6";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ libmysqlclient which ];

Fixed
