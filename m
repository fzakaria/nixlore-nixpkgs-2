From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: fix source fetching
Date: Fri, 13 May 2022 18:58:50 +0000
Message-ID: <172786.rc872698554@nixpkgs.nixlore.dev>
In-Reply-To: <172786.rc872523926@nixpkgs.nixlore.dev>
References: <172786@nixpkgs.nixlore.dev> <172786.rc872523926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172786#discussion_r872698554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -21,8 +21,8 @@
> [...]
>  { fullVersion
>  , url
> -, hash ? null
> -, sha256 ? null
> +, hash ? ""
> +, sha256 ? ""
>  , supportedCudaVersions ? [ ]
>  }:

but now you can't input an empty hash to calculate the hash for the first time.
