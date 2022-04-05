From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Tue, 05 Apr 2022 19:30:59 +0000
Message-ID: <167016.rc843188529@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r843188529
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/extension.nix b/pkgs/development/libraries/science/math/cudnn/extension.nix
> @@ -0,0 +1,112 @@
> [...]
> +    "10.2" = "8.3.2";
> +    "11.0" = "8.3.2";
> +    "11.1" = "8.3.2";
> +    "11.2" = "8.3.2";
> +    "11.3" = "8.3.2";
> +    "11.4" = "8.3.2";
> +    "11.5" = "8.3.2";
> +    "11.6" = "8.3.2";

CUDA 11.6 and cuDNN 8.3.2 are technically not compatible. Will `cudaPackages_11_6.cudnn` be marked as broken?
