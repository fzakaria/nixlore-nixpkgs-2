From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update/fix several python packages
Date: Mon, 21 Aug 2023 13:42:38 +0000
Message-ID: <250349.rc1300131469@nixpkgs.nixlore.dev>
In-Reply-To: <250349@nixpkgs.nixlore.dev>
References: <250349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250349#discussion_r1300131469
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
> @@ -26,24 +26,27 @@
> [...]
> -  version = "2023.6.0.rc1";
> +  version = "2023.7.0.rc0";
>    format = "pyproject";
>  
>    src = fetchFromGitHub {
>      owner = "CoffeaTeam";
> -    repo = pname;
> +    repo = "coffea";

See above.
