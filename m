From: "jakobneufeld" <jakobneufeld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nux: init at 0.1.4
Date: Sat, 20 Nov 2021 23:43:18 +0000
Message-ID: <146820.rc753727082@nixpkgs.nixlore.dev>
In-Reply-To: <146820.patch.dbb771467132@nixpkgs.nixlore.dev>
References: <146820@nixpkgs.nixlore.dev> <146820.patch.dbb771467132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146820#discussion_r753727082
X-GitHub-Login: jakobneufeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30394,7 +30394,7 @@ with pkgs;
>    neverball = callPackage ../games/neverball { };
>  
>    nexuiz = callPackage ../games/nexuiz { };
> -
> +  nux = callPackage ../tools/misc/nux { };

I fixed whitespace here.
