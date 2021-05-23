From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: octave_kernel at 0.32.0, metakernel at 0.27.5
Date: Sun, 23 May 2021 19:51:48 +0000
Message-ID: <123948.rc637593338@nixpkgs.nixlore.dev>
In-Reply-To: <123948.rc637360747@nixpkgs.nixlore.dev>
References: <123948@nixpkgs.nixlore.dev> <123948.rc637360747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123948#discussion_r637593338
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/octave/default.nix b/pkgs/applications/editors/jupyter-kernels/octave/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    argv = [
> +      "${launcher}/bin/octave_kernel"
> +      "-f"
> +      "{connection_file}"
> +    ];
> +    language = "octave";
> +    logo32 = ./logo-32x32.png;
> +    logo64 = ./logo-64x64.png;

I removed these and generated them from the octave source
