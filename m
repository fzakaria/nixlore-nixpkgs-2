From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] egl-wayland: 1.1.4 -> 1.1.6, fix pkg-config file
Date: Mon, 01 Feb 2021 23:35:55 +0000
Message-ID: <111541.rc568217017@nixpkgs.nixlore.dev>
In-Reply-To: <111541.patch.8724137a2743@nixpkgs.nixlore.dev>
References: <111541@nixpkgs.nixlore.dev> <111541.patch.8724137a2743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111541#discussion_r568217017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/egl-wayland/default.nix b/pkgs/development/libraries/egl-wayland/default.nix
> @@ -40,21 +40,17 @@ let
> [...]
>      rev = version;
> -    sha256 = "0wvamjcfycd7rgk7v14g2rin55xin9rfkxmivyay3cm08vnl7y1d";
> +    sha256 = "1n9lg8hpjgxlf7dpddkjhbslsfd0symla2wk6jjmnl9n9jv2gmzk";
>    };
>  
> -  # Add missing include
> -  # https://github.com/NVIDIA/egl-wayland/pull/24
> -  patches = [ ./eglmesaext.patch ];

Sorry that I missed that but please remove the patch file if it is no longer used.
