From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itchiodl: init at 2.1.2
Date: Sat, 28 Jan 2023 00:51:34 +0000
Message-ID: <212632.rc1089573178@nixpkgs.nixlore.dev>
In-Reply-To: <212632.patch.99deccdceca7@nixpkgs.nixlore.dev>
References: <212632@nixpkgs.nixlore.dev> <212632.patch.99deccdceca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212632#discussion_r1089573178
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/itchiodl/default.nix b/pkgs/games/itchiodl/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-U9oLrocwVdTqTQ26/MMiYO++yFGdOjnn8g+ea1jCl/A=";
> +  };
> +
> +  format = "pyproject";
> +
> +  nativeBuildInputs = [
> +    python3Packages.poetry-core
> +  ];

Should also use `with` here for some consistency.
