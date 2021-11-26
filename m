From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opendrop: init at 0.13.0
Date: Fri, 26 Nov 2021 12:15:07 +0000
Message-ID: <147127.rc757454393@nixpkgs.nixlore.dev>
In-Reply-To: <147127.patch.d66e1ac81097@nixpkgs.nixlore.dev>
References: <147127@nixpkgs.nixlore.dev> <147127.patch.d66e1ac81097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147127#discussion_r757454393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fleep/default.nix b/pkgs/development/python-modules/fleep/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-yPYrJY7lNk1/bB7R8/J46ZAg/D8KYKJK0eEIRuMdEEw=";
> +  };
> +
> +  pythonImportsCheck = [ "fleep" ];
> +

The package has tests we can run.
