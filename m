From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudatoolkit: reintroduce version 11.7.0 to master
Date: Wed, 10 Aug 2022 02:14:52 +0000
Message-ID: <185557.rc941946499@nixpkgs.nixlore.dev>
In-Reply-To: <185557.patch.df956cf4c1c0@nixpkgs.nixlore.dev>
References: <185557@nixpkgs.nixlore.dev> <185557.patch.df956cf4c1c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185557#discussion_r941946499
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/extension.nix b/pkgs/development/libraries/science/math/cudnn/extension.nix
> @@ -94,7 +94,23 @@ final: prev: let
> [...]
> +        supportedCudaVersions = [ "10.2" ];
> +      }
> +      rec {
> +        fileVersion = "11.6";
> +        fullVersion = "8.4.0.27";
> +        hash = "sha256-0Zva/ZgAx50p5vb/+p+eLBDREy1sL/ELFZPgV+dN0FA=";
> +        url = "${urlPrefix}/v${majorMinorPatch fullVersion}/local_installers/${fileVersion}/cudnn-linux-x86_64-${fullVersion}_cuda${fileVersion}-archive.tar.xz";
> +        supportedCudaVersions = [ "11.0" "11.1" "11.2" "11.3" "11.4" "11.4" "11.5" "11.6" "11.7" ];

duplicate 11.4
