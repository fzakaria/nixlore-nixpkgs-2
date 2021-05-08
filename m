From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build julia 1.5 on macos
Date: Sat, 08 May 2021 10:58:35 +0000
Message-ID: <114855.rc628736267@nixpkgs.nixlore.dev>
In-Reply-To: <114855.rc586205434@nixpkgs.nixlore.dev>
References: <114855@nixpkgs.nixlore.dev> <114855.rc586205434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114855#discussion_r628736267
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.5.nix b/pkgs/development/compilers/julia/1.5.nix
> @@ -12,7 +12,7 @@
>  , CoreServices, ApplicationServices
>  }:
>  
> -assert (!blas.isILP64) && (!lapack.isILP64);
> +# assert (!blas.isILP64) && (!lapack.isILP64);

Sorry to have not replied for so long - I will need to investigate further - I have a feeling that one always use openblas on darwin
