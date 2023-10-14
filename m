From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-zstd: init at 0.1.1
Date: Sat, 14 Oct 2023 14:28:33 +0000
Message-ID: <261035.rc1359410705@nixpkgs.nixlore.dev>
In-Reply-To: <261035.patch.dff9e5f8f6a4@nixpkgs.nixlore.dev>
References: <261035@nixpkgs.nixlore.dev> <261035.patch.dff9e5f8f6a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261035#discussion_r1359410705
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-zstd/package.nix b/pkgs/by-name/gu/guile-zstd/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    domain = "notabug.org";
> +    owner = "guile-zstd";
> +    repo = "guile-zstd";
> +    rev = "v${version}";
> +    hash = "sha256-IAyDoqb7qHAy666hxs6CCZrFnfwwV8AaR92XlQQ6FLE=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config texinfo ];

```suggestion
  strictDeps = true;
  nativeBuildInputs = [ autoreconfHook guile pkg-config texinfo ];
```
