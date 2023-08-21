From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-remapper: 1.5.0 -> 2.0.1
Date: Mon, 21 Aug 2023 14:16:12 +0000
Message-ID: <249777.rc1300176016@nixpkgs.nixlore.dev>
In-Reply-To: <249777.patch.135690307d28@nixpkgs.nixlore.dev>
References: <249777@nixpkgs.nixlore.dev> <249777.patch.135690307d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249777#discussion_r1300176016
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

```suggestion
    owner = "sezanzeb";
    repo = "input-remapper";
    rev = version;
```
