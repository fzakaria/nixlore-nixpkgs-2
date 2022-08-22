From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.0.0180 -> 9.0.0244
Date: Mon, 22 Aug 2022 14:34:41 +0000
Message-ID: <187868.rc951518446@nixpkgs.nixlore.dev>
In-Reply-To: <187868.patch.bfd2a6d47112@nixpkgs.nixlore.dev>
References: <187868@nixpkgs.nixlore.dev> <187868.patch.bfd2a6d47112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187868#discussion_r951518446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
> @@ -1,12 +1,12 @@
> [...]
> +  version = "9.0.0244";
>  
>    src = fetchFromGitHub {
>      owner = "vim";
>      repo = "vim";
>      rev = "v${version}";
> -    hash = "sha256-38l97auTi6cue457bfRHme5fvsAmvk1MT2va1E/qguw=";
> +    sha256 = "sha256-l6fLM6+tc1Wy1mjNPa/s73GKhhGBLz3OXUJgJN1wuxY=";

Can we keep one style and don't switch hash and sha256 around?
