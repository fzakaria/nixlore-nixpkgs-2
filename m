From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: octave_kernel at 0.32.0, metakernel at 0.27.5
Date: Sun, 20 Jun 2021 15:24:34 +0000
Message-ID: <123948.rc654951070@nixpkgs.nixlore.dev>
In-Reply-To: <123948.patch.30013a617464@nixpkgs.nixlore.dev>
References: <123948@nixpkgs.nixlore.dev> <123948.patch.30013a617464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123948#discussion_r654951070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/octave/default.nix b/pkgs/applications/editors/jupyter-kernels/octave/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  '';
> +
> +  sizedLogo = size: stdenv.mkDerivation {
> +    name = ''octave-logo-${octave.version}-${size}x${size}.png'';
> +
> +    src = octave.src;
> +
> +    buildInputs = [imagemagick];

```suggestion
    buildInputs = [ imagemagick ];
```
