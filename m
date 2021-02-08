From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-mock: 3.3.1 -> 3.5.1
Date: Mon, 08 Feb 2021 16:28:54 +0000
Message-ID: <109430.rc572185266@nixpkgs.nixlore.dev>
In-Reply-To: <109430.rc558377843@nixpkgs.nixlore.dev>
References: <109430@nixpkgs.nixlore.dev> <109430.rc558377843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109430#discussion_r572185266
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-mock/default.nix b/pkgs/development/python-modules/pytest-mock/default.nix
> @@ -1,41 +1,33 @@
> [...]
>  
>    meta = with lib; {
> -    description = "Thin-wrapper around the mock package for easier use with py.test.";
> -    homepage    = "https://github.com/pytest-dev/pytest-mock";
> -    license     = licenses.mit;
> +    description = "Thin-wrapper around the mock package for easier use with pytest";
> +    homepage = "https://github.com/pytest-dev/pytest-mock";
> +    license = with licenses; [ mit ];

Added, thanks.
