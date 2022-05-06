From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python pandoc-xnos
Date: Fri, 06 May 2022 21:37:01 +0000
Message-ID: <164328.rc867230330@nixpkgs.nixlore.dev>
In-Reply-To: <164328.patch.77e956ef7685@nixpkgs.nixlore.dev>
References: <164328@nixpkgs.nixlore.dev> <164328.patch.77e956ef7685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164328#discussion_r867230330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandoc-xnos/default.nix b/pkgs/development/python-modules/pandoc-xnos/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-beiGvN0DS6s8wFjcDKozDuwAM2OApX3lTRaUDRUqLeU=";
> +  };
> +
> +  propagatedBuildInputs = [ pandocfilters psutil ];
> +
> +  doCheck = true;
> +

```suggestion
```
We don't need to repeat the default.
