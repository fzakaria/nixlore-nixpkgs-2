From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] agdaPackages.standard-library: 1.4 -> 1.5
Date: Wed, 03 Feb 2021 09:49:46 +0000
Message-ID: <110830.rc569272661@nixpkgs.nixlore.dev>
In-Reply-To: <110830.rc569271075@nixpkgs.nixlore.dev>
References: <110830@nixpkgs.nixlore.dev> <110830.rc569271075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110830#discussion_r569272661
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/generic/default.nix b/pkgs/development/libraries/agda/generic/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    pname = "generic";
> -  version = "0.1.0.1";
> +  version = "0.1.0.2";
>  
>    src = fetchFromGitHub {
> -    repo = "Generic";
>      owner = "effectfully";
> +    repo = "Generic";

I did it on purpose, because I was of the impression that we usually list the repo owner first and the repo name second. :-)
