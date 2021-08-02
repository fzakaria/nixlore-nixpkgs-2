From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libmbim: 1.24.8 -> 1.26.0
Date: Mon, 02 Aug 2021 19:45:53 +0000
Message-ID: <132447.rc681226924@nixpkgs.nixlore.dev>
In-Reply-To: <132447.patch.e59d302e2548@nixpkgs.nixlore.dev>
References: <132447@nixpkgs.nixlore.dev> <132447.patch.e59d302e2548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132447#discussion_r681226924
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmbim/default.nix b/pkgs/development/libraries/libmbim/default.nix
> @@ -11,11 +12,11 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://www.freedesktop.org/software/libmbim/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-AlkHNhY//xDlcyGR/MwbmSCWlhbdxZYToAMFKhFqPCU=";
> +    sha256 = "1kqkx139z62w391bz6lwmcjg7v12jxlcm7hj88222xrcn8k0j7qy";
>    };
>  
>    outputs = [ "out" "dev" "man" ];

Do we want to switch from autotools to meson/ninja now, or wait for the first meson-only release? (Apparently some doc-generation steps are missing judging by the readme so we might want to wait, I guess)
