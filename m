From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chezmoi: 2.27.2 -> 2.28.0
Date: Thu, 08 Dec 2022 22:38:01 +0000
Message-ID: <204596.rc1043889383@nixpkgs.nixlore.dev>
In-Reply-To: <204596.rc1039680654@nixpkgs.nixlore.dev>
References: <204596@nixpkgs.nixlore.dev> <204596.rc1039680654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204596#discussion_r1043889383
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/chezmoi/default.nix b/pkgs/tools/misc/chezmoi/default.nix
> @@ -7,31 +11,37 @@ buildGoModule rec {
>    src = fetchFromGitHub {
>      owner = "twpayne";
>      repo = "chezmoi";
> -    rev = "v${version}";
> -    sha256 = "sha256-pQpH5rssPiO/m/EddH693n4KxpSCp2x3G8b7Xtw+H+8=";
> +    rev = "refs/tags/v${version}";

I'm not sure about changing this universally but fair enough
