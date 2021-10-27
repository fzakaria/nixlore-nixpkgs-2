From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] statix: init at 0.3.1; vimPlugins.statix: init at 0.1.0
Date: Wed, 27 Oct 2021 08:34:47 +0000
Message-ID: <143064.rc737234488@nixpkgs.nixlore.dev>
In-Reply-To: <143064.patch.19fec7306e6f@nixpkgs.nixlore.dev>
References: <143064@nixpkgs.nixlore.dev> <143064.patch.19fec7306e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143064#discussion_r737234488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/statix/default.nix b/pkgs/tools/nix/statix/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-K0hEIdR/LMs3ti0ZW0V7FC9EkmAqedqATHXMGVu/6UE=";
> +  };
> +
> +  cargoSha256 = "sha256-A7oLDu5xuWD6Efyq33sSSCrKLm1pInislrnYZYEKWAA=";
> +
> +  cargoBuildFlags = lib.optionals withJson [ "--features" "json" ];

```suggestion
  cargoBuildFlags = [ "--features" "json" ];
```
