From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagsuite: init at 1.80
Date: Mon, 29 Aug 2022 20:45:14 +0000
Message-ID: <188718.rc957779602@nixpkgs.nixlore.dev>
In-Reply-To: <188718.rc957764410@nixpkgs.nixlore.dev>
References: <188718@nixpkgs.nixlore.dev> <188718.rc957764410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188718#discussion_r957779602
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/pagsuite/default.nix b/pkgs/applications/science/math/pagsuite/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  enableParallelBuilding = false;
> +
> +  meta = with lib; {
> +    description = "Optimization tools for the (P)MCM problem";
> +    homepage = "https://gitlab.com/kumm/pagsuite";
> +    platforms = platforms.unix;

Done.
