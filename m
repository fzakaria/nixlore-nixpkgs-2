From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easycrypt: init at 2022.04
Date: Wed, 27 Apr 2022 15:13:15 +0000
Message-ID: <170602.rc859924764@nixpkgs.nixlore.dev>
In-Reply-To: <170602.patch.df6e6a8cc499@nixpkgs.nixlore.dev>
References: <170602@nixpkgs.nixlore.dev> <170602.patch.df6e6a8cc499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170602#discussion_r859924764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/easycrypt/default.nix b/pkgs/applications/science/logic/easycrypt/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    zarith
> +  ];
> +
> +  propagatedBuildInputs = [ why3 ];
> +
> +  strictDeps = true;
> +
> +  preConfigure = ''

```suggestion
  postPatch = ''
```
