From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-commenter: add darwin platform
Date: Thu, 10 Dec 2020 17:33:32 +0000
Message-ID: <106556.rc540362053@nixpkgs.nixlore.dev>
In-Reply-To: <106556.rc540359467@nixpkgs.nixlore.dev>
References: <106556@nixpkgs.nixlore.dev> <106556.rc540359467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106556#discussion_r540362053
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/github-commenter/default.nix b/pkgs/development/tools/github-commenter/default.nix
> @@ -1,16 +1,18 @@
> [...]
> +    sha256 = "HgiCgyig+49g275G6zZ0kGTxt1TSfFK8kt+SOf4ei74=";
>    };
>  
> +  vendorSha256 = "Gw+cR5sA5MGuclcvur8olmRtK04LDP5vKJ5k7yZO3B0=";
> +
>    goPackagePath = "github.com/cloudposse/${pname}";
>  
>    goDeps = ./deps.nix;

ah, indeed. done
