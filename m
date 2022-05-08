From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Sun, 08 May 2022 19:30:34 +0000
Message-ID: <171959.rc867532635@nixpkgs.nixlore.dev>
In-Reply-To: <171959@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r867532635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
> @@ -1,11 +1,28 @@
> [...]
> +  format = "setuptools";
>  
>    disabled = pythonOlder "3.7";
>  
> +  preBuild = ''
> +    # unused
> +    rm pyproject.toml
> +  '';

What in the file is causing problems? I didn't see a problematic line on first sight.
