From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: init at 2.2.0
Date: Tue, 16 Nov 2021 19:19:06 +0000
Message-ID: <138975.rc750588496@nixpkgs.nixlore.dev>
In-Reply-To: <138975.rc750550406@nixpkgs.nixlore.dev>
References: <138975@nixpkgs.nixlore.dev> <138975.rc750550406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138975#discussion_r750588496
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sydbox/default.nix b/pkgs/os-specific/linux/sydbox/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +      perl
> +      which
> +    ];
> +
> +  enableParallelBuilding = true;
> +
> +  configureFlags = [ ]
> +    ++ lib.optionals installTests [ "--enable-installed-tests"

Thank you.

Do you think it is sensible to open a PR just for this or should I correct it with the next update?
