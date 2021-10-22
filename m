From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages: removes Python2 broken packages
Date: Fri, 22 Oct 2021 13:06:24 +0000
Message-ID: <141794.rc734523793@nixpkgs.nixlore.dev>
In-Reply-To: <141794.rc734459374@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev> <141794.rc734459374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794#discussion_r734523793
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -87,22 +108,60 @@ stdenv.mkDerivation rec {
> [...]
> +    #vecLib # Missing: https://pypi.org/project/vecLib/
> +    zstandard
> +    zstd
> +  ]);
> +
>    postInstall = ''
> -    wrapProgram $out/bin/grass76 \
> +    wrapProgram $out/bin/grass78 \

Done
