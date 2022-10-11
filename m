From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cudatoolkit: introduce 11.8.0
Date: Tue, 11 Oct 2022 16:10:41 +0000
Message-ID: <194705.rc992528779@nixpkgs.nixlore.dev>
In-Reply-To: <194705.rc989592657@nixpkgs.nixlore.dev>
References: <194705@nixpkgs.nixlore.dev> <194705.rc989592657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194705#discussion_r992528779
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/versions.toml b/pkgs/development/compilers/cudatoolkit/versions.toml
> @@ -61,7 +61,13 @@ sha256 = "sha256-qyGa/OALdCABEyaYZvv/derQN7z8I1UagzjCaEyYTX4="
> [...]
>  ["11.7"]
> -version = "11.7.0"
> -url = "https://developer.download.nvidia.com/compute/cuda/11.7.0/local_installers/cuda_11.7.0_515.43.04_linux.run"
> -sha256 = "sha256-CH/fy7ofeVQ7H3jkOo39rF9tskLQQt3oIOFtwYWJLyY="
> +version = "11.7.1"
> +url = "https://developer.download.nvidia.com/compute/cuda/11.7.1/local_installers/cuda_11.7.1_515.65.01_linux.run"
> +sha256 = "sha256-UihqKXBlSbfQ/usOfj7KGxUofENqafqICtOFsb4+BNs="
> +gcc = "gcc11"

sorry about that, I forgot to remove the patch when rebasing.
