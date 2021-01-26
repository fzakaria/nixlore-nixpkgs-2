From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: 0.4.4 -> 0.5.0
Date: Tue, 26 Jan 2021 13:17:19 +0000
Message-ID: <110837.rc564501488@nixpkgs.nixlore.dev>
In-Reply-To: <110837.rc564492557@nixpkgs.nixlore.dev>
References: <110837@nixpkgs.nixlore.dev> <110837.rc564492557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110837#discussion_r564501488
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -31,13 +32,13 @@ let
> [...]
> +    version = "0.5.0";
>  
>      src = fetchFromGitHub {
>        owner = "neovim";
>        repo = "neovim";
> -      rev = "v${version}";
> -      sha256 = "11zyj6jvkwas3n6w1ckj3pk6jf81z1g7ngg4smmwm7c27y2a6f2m";
> +      rev = "78f0f00cd5f6f09320851e51fe61eb818e595f39";

This PR will be updated once `0.5.0` is released. `0.5.0` will be a stable release.
