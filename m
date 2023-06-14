From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.flet: 0.6.2 -> 0.7.4
Date: Wed, 14 Jun 2023 15:42:53 +0000
Message-ID: <237696.rc1229832301@nixpkgs.nixlore.dev>
In-Reply-To: <237696.rc1229528635@nixpkgs.nixlore.dev>
References: <237696@nixpkgs.nixlore.dev> <237696.rc1229528635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237696#discussion_r1229832301
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flet/pyproject.toml.patch b/pkgs/development/python-modules/flet/pyproject.toml.patch
> @@ -1,11 +1,15 @@
> [...]
>  -watchdog = "^2.2.1"
>  +watchdog = ">=2.2.1"
>   oauthlib = "^3.2.2"
>   websockets = "^10.4"
> - httpx = "^0.23.3"
> +-httpx = "^0.23.3"
> ++httpx = ">=0.23.3"
> + packaging = "^23.0"

Thanks for the feedback. Done.
