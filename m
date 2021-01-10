From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] staticjinja: enable tests; lift to top level
Date: Sun, 10 Jan 2021 14:51:29 +0000
Message-ID: <104401.rc554578283@nixpkgs.nixlore.dev>
In-Reply-To: <104401.rc554572191@nixpkgs.nixlore.dev>
References: <104401@nixpkgs.nixlore.dev> <104401.rc554572191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104401#discussion_r554578283
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/staticjinja/default.nix b/pkgs/development/python-modules/staticjinja/default.nix
> @@ -1,24 +1,43 @@
> [...]
> +  propagatedBuildInputs = [
> +    jinja2
> +    docopt
> +    easywatch
> +  ];
> +
> +  checkInputs = [
> +    pytest

Done (and the rest too)
