From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digikam: 7.10.0 -> 8.0.0
Date: Wed, 14 Jun 2023 06:46:45 +0000
Message-ID: <237482.rc1229093472@nixpkgs.nixlore.dev>
In-Reply-To: <237482.rc1227915775@nixpkgs.nixlore.dev>
References: <237482@nixpkgs.nixlore.dev> <237482.rc1227915775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237482#discussion_r1229093472
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/digikam/default.nix b/pkgs/applications/graphics/digikam/default.nix
> @@ -56,11 +57,11 @@
> [...]
>    pname   = "digikam";
> -  version = "7.10.0";
> +  version = "8.0.0";
>  
>    src = fetchurl {
>      url = "mirror://kde/stable/${pname}/${version}/digiKam-${version}.tar.xz";
> -    sha256 = "sha256-o/MPAbfRttWFgivNXr+N9p4P8CRWOnJGLr+AadvaIuE=";
> +    sha256 = "sha256-ECxxK2IJ/irId8mx0BnaytrxFa35FVcNJoFgZtFR6Ec=";

Thanks for fixing it! Don't forget to squash your commits into one.
