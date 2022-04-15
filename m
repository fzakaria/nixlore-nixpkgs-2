From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 07:22:15 +0000
Message-ID: <168748.rc851111839@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851102962@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851102962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851111839
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -1,6 +1,8 @@
>  { stdenv
>  , lib
> -, cudatoolkit
> +, zlib
> +, autoPatchelfHook
> +, cudaPackages

That's a good one...
