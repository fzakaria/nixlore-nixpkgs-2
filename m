From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cobang: init at 0.9.6
Date: Fri, 04 Mar 2022 23:33:10 +0000
Message-ID: <149729.rc819983213@nixpkgs.nixlore.dev>
In-Reply-To: <149729.rc819972536@nixpkgs.nixlore.dev>
References: <149729@nixpkgs.nixlore.dev> <149729.rc819972536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149729#discussion_r819983213
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/single-version/default.nix b/pkgs/development/python-modules/single-version/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-I8ATQzPRH9FVjqPoqrNjYMBU5azpmkLjRmHcz943C10=";
> +  };
> +
> +  patches = [
> +    ./0001-set-poetry-core.patch
> +  ];
> +
> +  propagatedBuildInputs = [ poetry-core ];

Done
