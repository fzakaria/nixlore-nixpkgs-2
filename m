From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update earthly maintainer and licenses list
Date: Fri, 20 Aug 2021 01:00:22 +0000
Message-ID: <134882.rc692585284@nixpkgs.nixlore.dev>
In-Reply-To: <134882.rc692502403@nixpkgs.nixlore.dev>
References: <134882@nixpkgs.nixlore.dev> <134882.rc692502403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134882#discussion_r692585284
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/earthly/default.nix b/pkgs/development/tools/earthly/default.nix
> @@ -35,7 +35,7 @@ buildGoModule rec {
>      description = "Build automation for the container era";
>      homepage = "https://earthly.dev/";
>      changelog = "https://github.com/earthly/earthly/releases/tag/v${version}";
> -    license = licenses.bsl11;
> -    maintainers = with maintainers; [ mdsp ];
> +    license = with licenses; [ bsl11 mpl20 ];

I also saw that but couldn't find anything mpl licensed while quickly looking. Also I think this only represents the primary license as dependencies probably have lots of other licenses but I actually don't know that the intended meaning of the licenses attribute is.
