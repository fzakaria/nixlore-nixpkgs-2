From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transition from paperspace to gradient
Date: Tue, 29 Dec 2020 14:22:09 +0000
Message-ID: <103841.rc549722393@nixpkgs.nixlore.dev>
In-Reply-To: <103841.patch.3dcb575c24bb@nixpkgs.nixlore.dev>
References: <103841@nixpkgs.nixlore.dev> <103841.patch.3dcb575c24bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103841#discussion_r549722393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradient-utils/default.nix b/pkgs/development/python-modules/gradient-utils/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ wheel ];
> +  propagatedBuildInputs = [ hyperopt prometheus_client numpy ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace "numpy = \"1.19.3\"" "numpy = \"1.19.4\""

```suggestion
      --replace "numpy = \"1.19.3\"" "numpy"
```
