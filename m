From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libsass: init at 0.20.1
Date: Thu, 26 Nov 2020 02:48:42 +0000
Message-ID: <100521.rc530743629@nixpkgs.nixlore.dev>
In-Reply-To: <100521.patch.c2211b2d7a0c@nixpkgs.nixlore.dev>
References: <100521@nixpkgs.nixlore.dev> <100521.patch.c2211b2d7a0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100521#discussion_r530743629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libsass/default.nix b/pkgs/development/python-modules/libsass/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A straightforward binding of libsass for Python. Compile Sass/SCSS in Python with no Ruby stack at all!";
> +    homepage = "https://sass.github.io/libsass-python/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ SuperSandro2000 ];
> +  };
> +

```suggestion
  };
```
