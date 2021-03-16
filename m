From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bepasty: 0.5.0 -> 1.0.0
Date: Tue, 16 Mar 2021 07:59:38 +0000
Message-ID: <116429.rc594934210@nixpkgs.nixlore.dev>
In-Reply-To: <116429.patch.f3cd00858294@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev> <116429.patch.f3cd00858294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429#discussion_r594934210
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xstatic-asciinema-player/default.nix b/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  doCheck = false; # pypi version doesn't include tests
> +
> +  meta = {
> +    description = "asciinema-player packaged for setuptools";
> +    longDescription = ''
> +      Web player for terminal session recordings (as produced by asciinema recorder)
> +      that you can use on your website by simply adding <asciinema-player> tag

I don't think this description is very fitting here.
