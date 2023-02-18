From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add fastai
Date: Sat, 18 Feb 2023 06:19:50 +0000
Message-ID: <215614.rc1110704316@nixpkgs.nixlore.dev>
In-Reply-To: <215614.rc1110461672@nixpkgs.nixlore.dev>
References: <215614@nixpkgs.nixlore.dev> <215614.rc1110461672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215614#discussion_r1110704316
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbdev/default.nix b/pkgs/development/python-modules/nbdev/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-ITMCmuAb1lXONbP5MREpk8vfNSztoTEmT87W1o+fbIU=";
> +  };
> +
> +  propagatedBuildInputs = [ fastprogress fastcore asttokens astunparse watchdog execnb ghapi ];
> +  # no real tests
> +  doCheck = false;

nbdev is used in the fastai jupyter notebooks. and that package is also from fastai.
