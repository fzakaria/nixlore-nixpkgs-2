From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libmbim: 1.24.8 -> 1.26.0
Date: Mon, 02 Aug 2021 19:45:27 +0000
Message-ID: <132447.rc681226720@nixpkgs.nixlore.dev>
In-Reply-To: <132447.patch.e59d302e2548@nixpkgs.nixlore.dev>
References: <132447@nixpkgs.nixlore.dev> <132447.patch.e59d302e2548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132447#discussion_r681226720
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmbim/default.nix b/pkgs/development/libraries/libmbim/default.nix
> @@ -11,11 +12,11 @@
> [...]
> -  version = "1.24.8";
> +  version = "1.26.0";
>  
>    src = fetchurl {
>      url = "https://www.freedesktop.org/software/libmbim/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-AlkHNhY//xDlcyGR/MwbmSCWlhbdxZYToAMFKhFqPCU=";
> +    sha256 = "1kqkx139z62w391bz6lwmcjg7v12jxlcm7hj88222xrcn8k0j7qy";
>    };

Is the `libgudev` buildInput removable now, per the change notes?
