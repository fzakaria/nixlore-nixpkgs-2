From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] penelope: init at 0.9.2
Date: Wed, 27 Sep 2023 22:31:07 +0000
Message-ID: <240422.rc1339292435@nixpkgs.nixlore.dev>
In-Reply-To: <240422.patch.e930da4b0b13@nixpkgs.nixlore.dev>
References: <240422@nixpkgs.nixlore.dev> <240422.patch.e930da4b0b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240422#discussion_r1339292435
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/penelope/default.nix b/pkgs/development/python-modules/penelope/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      scripts=[
> +        'penelope.py',
> +      ],
> +    )
> +    EOF
> +  '';
> +
> +  installPhase = "install -Dm755 $src/penelope.py $out/bin/penelope";

```suggestion
```

Please consider installing the program as a [script](https://flit.pypa.io/en/stable/pyproject_toml.html#scripts-section)
