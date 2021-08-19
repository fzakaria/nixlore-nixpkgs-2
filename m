From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update earthly maintainer and licenses list
Date: Thu, 19 Aug 2021 21:33:48 +0000
Message-ID: <134882.rc692502403@nixpkgs.nixlore.dev>
In-Reply-To: <134882.patch.36c02c2e5ec0@nixpkgs.nixlore.dev>
References: <134882@nixpkgs.nixlore.dev> <134882.patch.36c02c2e5ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134882#discussion_r692502403
X-GitHub-Login: davidak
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

i think **this** version is not mpl20 **now**, so it should not be listed here
