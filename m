From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencl-headers: 2021.06.30 -> 2022.05.18
Date: Thu, 18 Aug 2022 18:39:04 +0000
Message-ID: <182909.rc949477188@nixpkgs.nixlore.dev>
In-Reply-To: <182909.rc949424346@nixpkgs.nixlore.dev>
References: <182909@nixpkgs.nixlore.dev> <182909.rc949424346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182909#discussion_r949477188
X-GitHub-Login: smancill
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

The [release page](https://github.com/KhronosGroup/OpenCL-CLHPP/releases/tag/v2022.05.18) shows the version as v2.0.17, but pointing to the tag v2022.05.18.

I can't do anything if upstream uses different versions for the release and the tag itself.
