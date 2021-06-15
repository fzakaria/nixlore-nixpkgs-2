From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GAViewer
Date: Tue, 15 Jun 2021 00:20:36 +0000
Message-ID: <126395.rc651360469@nixpkgs.nixlore.dev>
In-Reply-To: <126395.patch.37c7f67e5598@nixpkgs.nixlore.dev>
References: <126395@nixpkgs.nixlore.dev> <126395.patch.37c7f67e5598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126395#discussion_r651360469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gaviewer/default.nix b/pkgs/applications/science/math/gaviewer/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    platforms = with platforms; linux ++ darwin;
> +  };
> +
> +  src = fetchurl {
> +    url = "https://geometricalgebra.org/downloads/GAViewer-0.86.tar.gz";
> +    sha256 = "1k86fijpvim43nrwx5a7mj4ccdsr1cyqpkdx5zf3wia5kj0bpprb";
> +  };
> +

```suggestion
  nativeBuildInputs = [
    antlr
    pkg-config
  ];
```
