From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradm: 3.1-202012071814 -> 3.1-202102241600
Date: Fri, 14 May 2021 12:54:18 +0000
Message-ID: <117722.rc632506919@nixpkgs.nixlore.dev>
In-Reply-To: <117722.patch.b85094e0e971@nixpkgs.nixlore.dev>
References: <117722@nixpkgs.nixlore.dev> <117722.patch.b85094e0e971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117722#discussion_r632506919
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/gradm/default.nix b/pkgs/os-specific/linux/gradm/default.nix
> @@ -5,11 +5,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "gradm";
> -  version = "3.1-202012071814";
> +  version = "3.1-202102241600";
>  
>    src  = fetchurl {
>      url    = "http://grsecurity.net/stable/${pname}-${version}.tar.gz";

```suggestion
    url    = "https://grsecurity.net/stable/${pname}-${version}.tar.gz";
```
