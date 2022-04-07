From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagstamon: 3.2.1 -> 3.8.0
Date: Thu, 07 Apr 2022 18:28:28 +0000
Message-ID: <167512.rc845449643@nixpkgs.nixlore.dev>
In-Reply-To: <167512.patch.d997b0ab3537@nixpkgs.nixlore.dev>
References: <167512@nixpkgs.nixlore.dev> <167512.patch.d997b0ab3537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167512#discussion_r845449643
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nagstamon/default.nix b/pkgs/tools/misc/nagstamon/default.nix
> @@ -1,27 +1,47 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://nagstamon.ifw-dresden.de/files/stable/Nagstamon-${version}.tar.gz";
> -    sha256 = "1048x55g3nlyyggn6a36xmj24w4hv08llg58f4hzc0fwg074cd58";
> +  src = fetchFromGitHub {
> +    owner = "HenriWahl";
> +    repo = "Nagstamon";
> +    rev = "${version}";

```suggestion
    rev = "v${version}";
```
