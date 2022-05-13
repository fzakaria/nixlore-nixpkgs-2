From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: fix source fetching
Date: Fri, 13 May 2022 15:32:06 +0000
Message-ID: <172786.rc872523926@nixpkgs.nixlore.dev>
In-Reply-To: <172786.patch.75efb8267438@nixpkgs.nixlore.dev>
References: <172786@nixpkgs.nixlore.dev> <172786.patch.75efb8267438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172786#discussion_r872523926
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

Is the assert one line below now useless?
