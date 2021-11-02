From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortran-language-server: init at 1.12.0
Date: Tue, 02 Nov 2021 09:52:34 +0000
Message-ID: <144121.rc740886883@nixpkgs.nixlore.dev>
In-Reply-To: <144121.rc740300937@nixpkgs.nixlore.dev>
References: <144121@nixpkgs.nixlore.dev> <144121.rc740300937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144121#discussion_r740886883
X-GitHub-Login: sheepforce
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

This is a pure executable Python application. There is no documented module one could import and there is also no test case, the fls isn't meant to be used interactively from a command line. Which kind of test would you suggest? I am a little bit lost there.
