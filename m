From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.TclpTk: init at 1.09
Date: Mon, 06 Jun 2022 20:47:12 +0000
Message-ID: <175775.rc890550198@nixpkgs.nixlore.dev>
In-Reply-To: <175775.patch.26b1b6a6c60f@nixpkgs.nixlore.dev>
References: <175775@nixpkgs.nixlore.dev> <175775.patch.26b1b6a6c60f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175775#discussion_r890550198
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -21031,6 +21031,36 @@ let
> [...]
> +    propagatedBuildInputs = [
> +      ClassISA
> +      SubName
> +      Tcl
> +      TestDeep
> +    ];
> +    buildPhase = ''
> +      echo $TCLLIBPATH

I missed out on this `echo`. Can you remove it?
