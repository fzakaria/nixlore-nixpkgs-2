From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gios: init at 1.0.1
Date: Fri, 28 May 2021 07:22:53 +0000
Message-ID: <123171.rc641327602@nixpkgs.nixlore.dev>
In-Reply-To: <123171.rc637555233@nixpkgs.nixlore.dev>
References: <123171@nixpkgs.nixlore.dev> <123171.rc637555233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123171#discussion_r641327602
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gios/default.nix b/pkgs/development/python-modules/gios/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "031z5j1j961pcw8s4ajj5z2xn2jxb2hyfn3x3bxbaagwl9a5qkvn";
> +  };
> +
> +  propagatedBuildInputs = [
> +    aiohttp
> +    click

I guess that it's a left-over. Removed, thanks for the feedback.
