From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Thu, 14 Sep 2023 16:59:26 +0000
Message-ID: <227869.rc1326276059@nixpkgs.nixlore.dev>
In-Reply-To: <227869.patch.5f554d4cd41e@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev> <227869.patch.5f554d4cd41e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#discussion_r1326276059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/periodiq/default.nix b/pkgs/development/python-modules/periodiq/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-Ar0n+Wi1OUtRdhVxrU7Nz4je8ylaHgPZbXE0a30hzU0=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'poetry>=0.12' 'poetry-core' \
> +      --replace 'poetry.masonry.api' 'poetry.core.masonry.api'

We should probably upstream this
