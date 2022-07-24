From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osl: 1.10.9 -> 1.11.17.0
Date: Sun, 24 Jul 2022 16:10:39 +0000
Message-ID: <182559.rc928280297@nixpkgs.nixlore.dev>
In-Reply-To: <182559.patch.064c07db9a9e@nixpkgs.nixlore.dev>
References: <182559@nixpkgs.nixlore.dev> <182559.patch.064c07db9a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182559#discussion_r928280297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/osl/default.nix b/pkgs/development/compilers/osl/default.nix
> @@ -1,46 +1,76 @@
> [...]
>  
>    preConfigure = "patchShebangs src/liboslexec/serialize-bc.bash ";
>  
> -  nativeBuildInputs = [ cmake boost_static flex bison];
> +  nativeBuildInputs = [
> +    clang
> +    cmake
> +    boost_static

boost in nativeBuildInputs? Don't we compile against it?
