From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x86info: 1.30 -> unstable-2021-08-07
Date: Wed, 23 Mar 2022 04:23:15 +0000
Message-ID: <165163.rc832835149@nixpkgs.nixlore.dev>
In-Reply-To: <165163.patch.58b569fa72a1@nixpkgs.nixlore.dev>
References: <165163@nixpkgs.nixlore.dev> <165163.patch.58b569fa72a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165163#discussion_r832835149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/x86info/default.nix b/pkgs/os-specific/linux/x86info/default.nix
> @@ -1,40 +1,50 @@
> [...]
>    };
>  
> -  preConfigure = ''
> -    patchShebangs .
> +  buildInputs = [
> +    pciutils
> +    pkg-config
> +    python3

Those go into nativeBuildInputs.
