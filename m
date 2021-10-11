From: "tomcur" <tomcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rPackages.R_cache: fix build
Date: Mon, 11 Oct 2021 13:52:39 +0000
Message-ID: <129746.rc726139009@nixpkgs.nixlore.dev>
In-Reply-To: <129746.rc726111046@nixpkgs.nixlore.dev>
References: <129746@nixpkgs.nixlore.dev> <129746.rc726111046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129746#discussion_r726139009
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -640,6 +673,9 @@ let
>      "x12GUI"
>    ];
>  
> +  packagesRequiringHome = [
> +  ];
> +

More packages have the $HOME issue, though it's been fixed in a different way for `R_cache`. I think the idea now is for packages to be entered here in separate PRs (e.g., `R_filesets` https://github.com/NixOS/nixpkgs/pull/129746#pullrequestreview-759663704).
