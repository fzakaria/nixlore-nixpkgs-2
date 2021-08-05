From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrscope: 0.7.0 -> 0.7.1
Date: Thu, 05 Aug 2021 14:55:07 +0000
Message-ID: <132333.rc683532439@nixpkgs.nixlore.dev>
In-Reply-To: <132333.rc680535785@nixpkgs.nixlore.dev>
References: <132333@nixpkgs.nixlore.dev> <132333.rc680535785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132333#discussion_r683532439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/corrscope/default.nix b/pkgs/applications/video/corrscope/default.nix
> @@ -1,31 +1,28 @@
> [...]
>    };
> 
> -  postPatch = ''
> -    substituteInPlace setup.py \
> -      --replace 'attrs>=18.2.0,<19.0.0' 'attrs>=18.2.0' \
> -      --replace 'numpy>=1.15,<2.0,!=1.19.4' 'numpy>=1.15,<2.0'
> -  '';
> +  format = "wheel";

I think we should build this from source, too. Shouldn't be that hard and probably just requires setting the format to poetry.
