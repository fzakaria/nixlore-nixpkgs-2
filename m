From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamlink: 3.2.0 -> 4.1.0; pythonPackages.versioningit: init at 1.1.1
Date: Mon, 02 May 2022 23:11:32 +0000
Message-ID: <171179.rc863251121@nixpkgs.nixlore.dev>
In-Reply-To: <171179.rc863124328@nixpkgs.nixlore.dev>
References: <171179@nixpkgs.nixlore.dev> <171179.rc863124328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171179#discussion_r863251121
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/versioningit/default.nix b/pkgs/development/python-modules/versioningit/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  format = "pyproject";
> +
> +  propagatedBuildInputs = [
> +    importlib-metadata
> +    packaging
> +    setuptools
> +    tomli
> +  ];

Okay, I was able to get the tests working properly (except some that want to write to Nix store)
