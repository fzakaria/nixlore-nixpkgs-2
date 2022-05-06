From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pls: init at 4.0.3
Date: Fri, 06 May 2022 16:24:29 +0000
Message-ID: <171814.rc866986453@nixpkgs.nixlore.dev>
In-Reply-To: <171814.patch.fd33656e3d31@nixpkgs.nixlore.dev>
References: <171814@nixpkgs.nixlore.dev> <171814.patch.fd33656e3d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171814#discussion_r866986453
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pls/default.nix b/pkgs/tools/misc/pls/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    pyyaml
> +    rich
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://dhruvkb.github.io/pls/";
> +    description = "pls is a prettier and powerful ls for the pros";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```

see https://github.com/dhruvkb/pls/blob/main/pyproject.toml#L8
