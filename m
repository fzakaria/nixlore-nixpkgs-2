From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-airflow: 2.3.4 -> 2.4.1
Date: Wed, 05 Oct 2022 18:22:32 +0000
Message-ID: <194113.rc988216867@nixpkgs.nixlore.dev>
In-Reply-To: <194113.rc986102686@nixpkgs.nixlore.dev>
References: <194113@nixpkgs.nixlore.dev> <194113.rc986102686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194113#discussion_r988216867
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/configupdater/default.nix b/pkgs/development/python-modules/configupdater/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    inherit version;
> +    pname = "ConfigUpdater";
> +    sha256 = "sha256-RvDHTXPvpyN3Z2S0PJc59oBSSV3T1zQxnB0OtYUR8Vs=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.cfg \
> +      --replace '--cov' '#--cov'

Yes I guess in a future version they could append something after `--cov` that's useful
