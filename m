From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python pandoc-xnos
Date: Wed, 27 Apr 2022 15:32:03 +0000
Message-ID: <164328.rc859945304@nixpkgs.nixlore.dev>
In-Reply-To: <164328.patch.77e956ef7685@nixpkgs.nixlore.dev>
References: <164328@nixpkgs.nixlore.dev> <164328.patch.77e956ef7685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164328#discussion_r859945304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandoc-xnos/default.nix b/pkgs/development/python-modules/pandoc-xnos/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-beiGvN0DS6s8wFjcDKozDuwAM2OApX3lTRaUDRUqLeU=";
> +  };
> +
> +  propagatedBuildInputs = [ pandocfilters psutil ];
> +
> +  doCheck = false;

There are tests https://github.com/tomduck/pandoc-xnos/tree/master/test
