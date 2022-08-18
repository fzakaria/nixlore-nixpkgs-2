From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencl-headers: 2021.06.30 -> 2022.05.18
Date: Thu, 18 Aug 2022 17:39:45 +0000
Message-ID: <182909.rc949424346@nixpkgs.nixlore.dev>
In-Reply-To: <182909.patch.b446b0451486@nixpkgs.nixlore.dev>
References: <182909@nixpkgs.nixlore.dev> <182909.patch.b446b0451486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182909#discussion_r949424346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencl-clhpp/default.nix b/pkgs/development/libraries/opencl-clhpp/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "2.0.17";
>  
>    src = fetchFromGitHub {
>      owner = "KhronosGroup";
>      repo = "OpenCL-CLHPP";
> -    rev = "v${version}";
> -    sha256 = "sha256-A12GdevbMaO2QkGAk3VsXzwcDkF+6dEapse2xfdqzPM=";
> +    rev = "v2022.05.18"; # XXX: tag uses different name than current release

Is this the new version format? If so please update version accordingly.
