From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashlink: init at 1.12
Date: Mon, 27 Jun 2022 11:36:19 +0000
Message-ID: <179019.rc907285179@nixpkgs.nixlore.dev>
In-Reply-To: <179019.patch.58f73da66884@nixpkgs.nixlore.dev>
References: <179019@nixpkgs.nixlore.dev> <179019.patch.58f73da66884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179019#discussion_r907285179
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/hashlink/default.nix b/pkgs/development/interpreters/hashlink/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    mbedtls
> +    openal
> +    pcre
> +    SDL2
> +    sqlite
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

makeFlags is `configurePhase` which comes before `buildPhase`.
