From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terra: 1.0.0-beta3 -> 1.0.0-beta5
Date: Mon, 06 Jun 2022 22:18:04 +0000
Message-ID: <175783.rc890612547@nixpkgs.nixlore.dev>
In-Reply-To: <175783.patch.4d96447ebf3b@nixpkgs.nixlore.dev>
References: <175783@nixpkgs.nixlore.dev> <175783.patch.4d96447ebf3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175783#discussion_r890612547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -30,12 +30,12 @@ let
>  
>  in stdenv.mkDerivation rec {
>    pname = "terra";
> -  version = "1.0.0-beta3_${builtins.substring 0 7 src.rev}";
> +  version = "1.0.0-beta5_${builtins.substring 0 7 src.rev}";

```suggestion
  version = "1.0.0-beta5";
```
We are phasing that pattern out of go packages.
