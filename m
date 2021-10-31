From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: 1.3.3 -> 1.4.2
Date: Sun, 31 Oct 2021 08:12:06 +0000
Message-ID: <143654.rc739774122@nixpkgs.nixlore.dev>
In-Reply-To: <143654.rc739236115@nixpkgs.nixlore.dev>
References: <143654@nixpkgs.nixlore.dev> <143654.rc739236115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143654#discussion_r739774122
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -95,51 +129,88 @@ _EOF
> [...]
> -    "-lx265"
> -  ];
> +  NIX_LDFLAGS = [ "-lx265" ];
>  
> -  preBuild = ''
> -    cd build
> -  '';
> +  preBuild = "cd build";

Good point, but this can go completely.
