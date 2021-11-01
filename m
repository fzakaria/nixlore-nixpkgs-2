From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortran-language-server: init at 1.12.0
Date: Mon, 01 Nov 2021 15:26:18 +0000
Message-ID: <144121.rc740300937@nixpkgs.nixlore.dev>
In-Reply-To: <144121.patch.d86143af529b@nixpkgs.nixlore.dev>
References: <144121@nixpkgs.nixlore.dev> <144121.patch.d86143af529b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144121#discussion_r740300937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fortran-language-server/default.nix b/pkgs/development/tools/fortran-language-server/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  pname = "fortran-language-server";
> +  version = "1.12.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "7Dkh7yPX4rULkzfJFxg47YxrCaxuHk+k3TOINHS9T5A=";
> +  };
> +

Please add a checkPhase and add a pythonImportsCheck
