From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.quart: init at 0.17.0
Date: Sat, 06 Aug 2022 01:29:29 +0000
Message-ID: <168268.rc939463778@nixpkgs.nixlore.dev>
In-Reply-To: <168268.patch.cc54d4f45e78@nixpkgs.nixlore.dev>
References: <168268@nixpkgs.nixlore.dev> <168268.patch.cc54d4f45e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168268#discussion_r939463778
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    click
> +    aiofiles
> +    jinja2
> +    hypercorn
> +    itsdangerous
> +    blinker
> +    werkzeug
> +    poetry

Could this be substituted with `poetry-core`?
