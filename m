From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.{fsspec,gcsfs,s3fs}: 2022.8.2 -> 2022.10.0
Date: Tue, 01 Nov 2022 13:53:29 +0000
Message-ID: <198908.rc1010455383@nixpkgs.nixlore.dev>
In-Reply-To: <198908.patch.186bd9088465@nixpkgs.nixlore.dev>
References: <198908@nixpkgs.nixlore.dev> <198908.patch.186bd9088465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198908#discussion_r1010455383
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fsspec/default.nix b/pkgs/development/python-modules/fsspec/default.nix
> @@ -13,20 +13,21 @@
> [...]
>  , tqdm
> +, nix-update-script
>  }:
>  
>  buildPythonPackage rec {
>    pname = "fsspec";
> -  version = "2022.8.2";
> +  version = "2022.10.0";

It's usually required to update [gcsfs](https://github.com/fsspec/gcsfs/blob/2022.10.0/requirements.txt#L6), [s3fs](https://github.com/fsspec/s3fs/blob/2022.10.0/requirements.txt#L2) and perhaps others modules in the process.
