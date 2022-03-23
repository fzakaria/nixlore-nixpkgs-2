From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Wed, 23 Mar 2022 15:35:45 +0000
Message-ID: <164646.rc833415155@nixpkgs.nixlore.dev>
In-Reply-To: <164646.rc832772807@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.rc832772807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r833415155
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -295,19 +326,88 @@ buildStdenv.mkDerivation ({
> [...]
> +  '';
> +
> +  postBuild = ''
> +    cd ..
> +  '';
>  
> +  makeFlags = extraMakeFlags;
> +  #separateDebugInfo = enableDebugSymbols;

Do you have the build log? Building `firefox` is quite wild for my PC. :crying_cat_face:
