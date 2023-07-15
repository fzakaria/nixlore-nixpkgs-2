From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Sat, 15 Jul 2023 23:35:21 +0000
Message-ID: <243459.rc1264584121@nixpkgs.nixlore.dev>
In-Reply-To: <243459.patch.91a6e509ff5d@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev> <243459.patch.91a6e509ff5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1264584121
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-radix-sr/default.nix b/pkgs/development/python-modules/py-radix-sr/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "py-radix";
> +    rev = "v${version}";
> +    hash = "sha256-aHV+NvPR4Gyk6bEpCftgBylis9rU7BWLpBMatjP4QmE=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +    --replace "name='py-radix'" "name='py-radix-sr'"

```suggestion
    substituteInPlace setup.py \
      --replace "name='py-radix'" "name='py-radix-sr'"
```

Indenting helps readability here.
