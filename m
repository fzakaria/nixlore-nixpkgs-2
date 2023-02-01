From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: 6.18 -> 6.19
Date: Wed, 01 Feb 2023 22:13:59 +0000
Message-ID: <212982.rc1093785968@nixpkgs.nixlore.dev>
In-Reply-To: <212982.patch.1dac9db7fd42@nixpkgs.nixlore.dev>
References: <212982@nixpkgs.nixlore.dev> <212982.patch.1dac9db7fd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212982#discussion_r1093785968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-youtube/default.nix b/pkgs/development/python-modules/sphinxcontrib-youtube/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nativeBuildInputs = [ flit-core ];
> +
> +  src = fetchFromGitHub {
> +        owner = "sphinx-contrib";
> +        repo = "youtube";
> +        rev = "v${version}";
> +        hash = "sha256-SUnnrzYJ6cOktE0IdnRWTvPGcL/eVS9obtHBMpS2s4A=";
> +      };

```suggestion
    owner = "sphinx-contrib";
    repo = "youtube";
    rev = "v${version}";
    hash = "sha256-SUnnrzYJ6cOktE0IdnRWTvPGcL/eVS9obtHBMpS2s4A=";
  };
```
