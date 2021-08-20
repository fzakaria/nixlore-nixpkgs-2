From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update earthly maintainer and licenses list
Date: Fri, 20 Aug 2021 01:17:37 +0000
Message-ID: <134882.rc692590316@nixpkgs.nixlore.dev>
In-Reply-To: <134882.rc692502403@nixpkgs.nixlore.dev>
References: <134882@nixpkgs.nixlore.dev> <134882.rc692502403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134882#discussion_r692590316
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

if i understand it correctly this unfree license will become open source (Mozilla Public License Version 2.0) on 2024-04-01 for Earthly v0.5

https://github.com/earthly/earthly/blob/main/licenses/BSL

so you could add  it at that point, but there will be a new version that will become open source later in the future

so in practice, this is not open source and you shouldn't use and support it. but that's just my opinion
