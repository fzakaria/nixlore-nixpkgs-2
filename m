From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit_11_{3,4}: init at 11.{3,4}.1
Date: Sat, 04 Sep 2021 08:07:48 +0000
Message-ID: <136655.rc702253865@nixpkgs.nixlore.dev>
In-Reply-To: <136655.rc702247615@nixpkgs.nixlore.dev>
References: <136655@nixpkgs.nixlore.dev> <136655.rc702247615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136655#discussion_r702253865
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/default.nix b/pkgs/development/compilers/cudatoolkit/default.nix
> @@ -56,5 +57,19 @@ in rec {
> [...]
> +  cudatoolkit_11_4 = common {
> +    version = "11.4.1";
> +    url = "https://developer.download.nvidia.com/compute/cuda/11.4.1/local_installers/cuda_11.4.1_470.57.02_linux.run";
> +    sha256 = "sha256:0180pb1zfajb9l6blr467xkx01yp3snfwm2xix8x52crf6d36v6x";
> +    gcc = gcc11;
> +  };
> +
>    cudatoolkit_11 = cudatoolkit_11_2;

I'd be happy to do that as well. Either in this pr or in a follow-up one.
