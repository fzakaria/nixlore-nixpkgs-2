From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typed-settings: init at 0.9.2
Date: Mon, 31 May 2021 15:42:11 +0000
Message-ID: <125093.rc642570731@nixpkgs.nixlore.dev>
In-Reply-To: <125093.patch.4c76ec49cb58@nixpkgs.nixlore.dev>
References: <125093@nixpkgs.nixlore.dev> <125093.patch.4c76ec49cb58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125093#discussion_r642570731
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typed-settings/default.nix b/pkgs/development/python-modules/typed-settings/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    click
> +  ];
> +
> +  meta = {
> +    description = "Typed settings based on attrs classes";
> +    homepage = "https://gitlab.com/sscherfke/typed-settings";
> +    license = lib.licenses.mit;
> +    maintainer = with lib.maintainers; [ fridh ];

```suggestion
    maintainers = with lib.maintainers; [ fridh ];
```
Could you change to this?

It might be too late to write here, if so I will open a new issue/PR.
