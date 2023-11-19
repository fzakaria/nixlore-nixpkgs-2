From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-remapper: 1.5.0 -> 2.0.1
Date: Sun, 19 Nov 2023 16:57:59 +0000
Message-ID: <249777.rc1398457074@nixpkgs.nixlore.dev>
In-Reply-To: <249777.patch.135690307d28@nixpkgs.nixlore.dev>
References: <249777@nixpkgs.nixlore.dev> <249777.patch.135690307d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249777#discussion_r1398457074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -33,21 +33,21 @@
> [...]
> -  version = "1.5.0";
> +  version = "2.0.1";
>  
>    src = fetchFromGitHub {
> -    rev = "e31a1b2bc5d23fe13130afcc242063196335399f";
> +    rev = version;
>      owner = "sezanzeb";
>      repo = "input-remapper";

```suggestion
    owner = "sezanzeb";
    repo = "input-remapper";
    rev = version;
```
