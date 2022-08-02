From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudatoolkit_11_7: init at 11.7.0
Date: Tue, 02 Aug 2022 01:19:46 +0000
Message-ID: <179912.rc935032086@nixpkgs.nixlore.dev>
In-Reply-To: <179912.patch.b139e331a40b@nixpkgs.nixlore.dev>
References: <179912@nixpkgs.nixlore.dev> <179912.patch.b139e331a40b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179912#discussion_r935032086
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/versions.toml b/pkgs/development/compilers/cudatoolkit/versions.toml
> @@ -59,3 +59,9 @@ version = "11.6.1"
>  url = "https://developer.download.nvidia.com/compute/cuda/11.6.1/local_installers/cuda_11.6.1_510.47.03_linux.run"
>  sha256 = "sha256-qyGa/OALdCABEyaYZvv/derQN7z8I1UagzjCaEyYTX4="
>  gcc = "gcc11"
> +
> +["11.7"]
> +version = "11.7.0"
> +url = "https://developer.download.nvidia.com/compute/cuda/11.7.0/local_installers/cuda_11.7.0_515.43.04_linux.run"
> +sha256 = "09igi62w2vg143ldshnh8ar6spxczn6kmr3q3wxm8y8zpb5xyzq8"

please use SRI hash here (see https://nixos.wiki/wiki/Nix_Hash)
