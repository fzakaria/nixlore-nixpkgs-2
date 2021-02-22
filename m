From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Mon, 22 Feb 2021 16:22:48 +0000
Message-ID: <95831.rc580386762@nixpkgs.nixlore.dev>
In-Reply-To: <95831.rc496287024@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.rc496287024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r580386762
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/server.nix b/pkgs/applications/editors/rstudio/server.nix
> @@ -0,0 +1,146 @@
> [...]
> +    sha256 = "037z0y32k1gdda192y5qn5hi7wp8wyap44mkjlklrgcqkmlcylb9";
> +  };
> +
> +  preConfigure =
> +    ''
> +      export RSTUDIO_VERSION_MAJOR=${verMajor}
> +      export RSTUDIO_VERSION_MINOR=${verMinor}
> +      export RSTUDIO_VERSION_PATCH=${verPatch}

great suggestion, thanks!
