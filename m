From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: 1.0.1 -> 1.1.0 @ 1432fbc8e
Date: Sun, 04 Apr 2021 22:44:04 +0000
Message-ID: <101633.rc606863050@nixpkgs.nixlore.dev>
In-Reply-To: <101633.patch.8479a427cd92@nixpkgs.nixlore.dev>
References: <101633@nixpkgs.nixlore.dev> <101633.patch.8479a427cd92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101633#discussion_r606863050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -1,20 +1,26 @@
> [...]
>      ''-DTTF_FONT_PATH="${placeholder "out"}/share/fonts/truetype/CharisSILB.ttf"''
>    ];
>  
> +  cmakeFlags = [
> +    "-DBINARY_RELEASE=ON"
> +  ];
> +
> +  enableParallelBuilding = true;

cmake sets this automatically.
