From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.emborg: init at 1.34
Date: Thu, 22 Dec 2022 21:12:58 +0000
Message-ID: <207188.rc1055854520@nixpkgs.nixlore.dev>
In-Reply-To: <207188.patch.b29c7906f8a0@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev> <207188.patch.b29c7906f8a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188#discussion_r1055854520
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emborg/default.nix b/pkgs/development/python-modules/emborg/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      sha256 = "3xg2z03FLKH4ckmiBZqE1FDjpgjgdO8OZL1ewrJlQ4o=";
> +    })
> +  ];
> +
> +  meta = with lib; {
> +    description = "Interactive command line interface to Borg Backup";
> +    homepage = "https://github.com/KenKundert/emborg";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```

See https://github.com/KenKundert/emborg/blob/master/pyproject.toml#L15
