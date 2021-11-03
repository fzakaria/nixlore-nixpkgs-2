From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortran-language-server: init at 1.12.0
Date: Wed, 03 Nov 2021 13:16:43 +0000
Message-ID: <144121.rc741925269@nixpkgs.nixlore.dev>
In-Reply-To: <144121.rc740300937@nixpkgs.nixlore.dev>
References: <144121@nixpkgs.nixlore.dev> <144121.rc740300937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144121#discussion_r741925269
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

You should be able to import it https://github.com/hansec/fortran-language-server/blob/master/fortls.py#L7

Does the cli have a --help or something?
