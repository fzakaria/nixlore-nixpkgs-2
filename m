From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Cinnamon v4.8
Date: Sun, 21 Mar 2021 03:46:46 +0000
Message-ID: <112147.rc598215589@nixpkgs.nixlore.dev>
In-Reply-To: <112147.rc571660405@nixpkgs.nixlore.dev>
References: <112147@nixpkgs.nixlore.dev> <112147.rc571660405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112147#discussion_r598215589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
> @@ -78,36 +77,34 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
>    preInstall = ''
>      rm -rfv $out
>    '';
>  
> -  doCheck = true;
> +  doCheck = false;

Please add a comment why tests are disabled.
