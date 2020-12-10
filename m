From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-commenter: add darwin platform
Date: Thu, 10 Dec 2020 17:37:34 +0000
Message-ID: <106556.rc540365116@nixpkgs.nixlore.dev>
In-Reply-To: <106556.patch.e02a8cf4731c@nixpkgs.nixlore.dev>
References: <106556@nixpkgs.nixlore.dev> <106556.patch.e02a8cf4731c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106556#discussion_r540365116
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/github-commenter/default.nix b/pkgs/development/tools/github-commenter/default.nix
> @@ -1,25 +1,25 @@
> [...]
> -    sha256 = "0y7yw7x8gqfbkqdfrwd9lffx3rrp62nz1aa86liy2dja97dacpij";
> +    sha256 = "HgiCgyig+49g275G6zZ0kGTxt1TSfFK8kt+SOf4ei74=";
>    };
>  
> -  goPackagePath = "github.com/cloudposse/${pname}";
> +  vendorSha256 = "Gw+cR5sA5MGuclcvur8olmRtK04LDP5vKJ5k7yZO3B0=";
>  
> -  goDeps = ./deps.nix;

Please also delete the `deps.nix` file (`git rm`)
