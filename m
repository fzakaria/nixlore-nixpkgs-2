From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nrfutil: 6.1 -> 6.1.3
Date: Sun, 24 Oct 2021 16:30:27 +0000
Message-ID: <142657.rc735141572@nixpkgs.nixlore.dev>
In-Reply-To: <142657.patch.7d3bb3928df8@nixpkgs.nixlore.dev>
References: <142657@nixpkgs.nixlore.dev> <142657.patch.7d3bb3928df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142657#discussion_r735141572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pc-ble-driver-py/default.nix b/pkgs/development/python-modules/pc-ble-driver-py/default.nix
> @@ -1,27 +1,60 @@
> [...]
>    };
>  
> -  # doCheck tries to write to the global python directory to install things
> -  doCheck = false;
> +  nativeBuildInputs = [
> +    cmake
> +    swig
> +    git

Why do we need git? Is it used to get a version number? That should be better patched.
