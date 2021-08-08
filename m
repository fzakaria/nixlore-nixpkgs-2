From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastnlo_toolkit: 2.3.1pre-2411 -> 2.5.0pre-2823
Date: Sun, 08 Aug 2021 17:44:50 +0000
Message-ID: <131970.rc684807268@nixpkgs.nixlore.dev>
In-Reply-To: <131970.rc684795513@nixpkgs.nixlore.dev>
References: <131970@nixpkgs.nixlore.dev> <131970.rc684795513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131970#discussion_r684807268
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix b/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix
> @@ -15,17 +16,23 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "fastnlo_toolkit";
> -  version = "2.3.1pre-2411";
> +  rev = "2823";

@roberth @SuperSandro2000 There needs to be some limit to nitpicking. We could set it to "if you would not make a PR to fix this, don't bring this up". In this case, the `fetchGit*` doesn't support `tag`, it supports `rev`, I did not invent the name. There are also plenty derivations that rely on `rec` instead of `let rev=""; in`, how about fixing those.
