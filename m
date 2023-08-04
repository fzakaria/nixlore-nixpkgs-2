From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: update application description
Date: Fri, 04 Aug 2023 20:55:20 +0000
Message-ID: <247173.rc1284840092@nixpkgs.nixlore.dev>
In-Reply-To: <247173.patch.c872e1e00220@nixpkgs.nixlore.dev>
References: <247173@nixpkgs.nixlore.dev> <247173.patch.c872e1e00220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247173#discussion_r1284840092
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
> @@ -72,7 +72,7 @@ in stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      homepage = "https://www.gromacs.org";
> -    license = licenses.gpl2;
> +    license = licenses.lgpl21;

```suggestion
    license = licenses.lgpl21Plus;
```
