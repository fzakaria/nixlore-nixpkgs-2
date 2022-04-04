From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 06:28:47 +0000
Message-ID: <167016.rc841401424@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc841299778@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc841299778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841401424
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    runHook preInstalHook
> +    rm LICENSE
> +    mkdir -p $out
> +    mv * $out
> +    runHook postInstallHook
> +  '';
> +
> +  meta = {

we can add a team in maintainers-list.nix
