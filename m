From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tts: 0.13.3 -> 0.14.0
Date: Tue, 16 May 2023 15:54:55 +0000
Message-ID: <232238.rc1195378962@nixpkgs.nixlore.dev>
In-Reply-To: <232238.patch.abc7af781e36@nixpkgs.nixlore.dev>
References: <232238@nixpkgs.nixlore.dev> <232238.patch.abc7af781e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232238#discussion_r1195378962
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/k-diffusion/default.nix b/pkgs/development/python-modules/k-diffusion/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, clean-fid
> +, clip-anytorch
> +, einops
> +, jsonmerge
> +, kornia
> +, pillow
> +, resize-right
> +, scikit-image

[eve.r] error: evaluation aborted with the following error message: 'Function called without required argument "scikit-image" at /nix/store/3hgr097asla1gxsl0hh4d0f9aj8nx21l-source/pkgs/development/python-modules/k-diffusion/default.nix:14, did you mean "scikitimage"?'
