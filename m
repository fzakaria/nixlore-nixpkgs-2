From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-remapper: 1.5.0 -> 2.0.1
Date: Tue, 22 Aug 2023 09:32:52 +0000
Message-ID: <249777.rc1301351696@nixpkgs.nixlore.dev>
In-Reply-To: <249777.rc1300176016@nixpkgs.nixlore.dev>
References: <249777@nixpkgs.nixlore.dev> <249777.rc1300176016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249777#discussion_r1301351696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -35,13 +35,13 @@ let
> [...]
> -  version = "1.5.0";
> +  version = "2.0.0";
>  
>    src = fetchFromGitHub {
> -    rev = "e31a1b2bc5d23fe13130afcc242063196335399f";
> +    rev = "9e04df79ca4dca77516a9864d740b9b2d4aef788";
>      owner = "sezanzeb";
>      repo = "input-remapper";

IIRC if there are tags those should be used. We could add the commit into an extra variable or leave it out and replace it with a fake hash.
