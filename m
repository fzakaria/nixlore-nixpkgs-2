From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Mon, 28 Sep 2020 23:25:47 +0000
Message-ID: <95831.rc496289275@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r496289275
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/server.nix b/pkgs/applications/editors/rstudio/server.nix
> @@ -0,0 +1,146 @@
> [...]
> +      done        
> +  '';
> +
> +  meta = with lib;
> +    { description = "Set of integrated tools for the R language";
> +      homepage = "https://www.rstudio.com/";
> +      license = licenses.agpl3;
> +      maintainers = with maintainers; [ ehmry changlinli ciil ];

@ehmry @changlinli  @ciil are you all good with being a maintainer for this package?
