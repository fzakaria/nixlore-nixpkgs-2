From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix python3Packages.jaxlibWithCuda
Date: Tue, 19 Apr 2022 18:37:48 +0000
Message-ID: <169279.rc853377089@nixpkgs.nixlore.dev>
In-Reply-To: <169279.rc853365909@nixpkgs.nixlore.dev>
References: <169279@nixpkgs.nixlore.dev> <169279.rc853365909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169279#discussion_r853377089
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/versions.toml b/pkgs/development/compilers/cudatoolkit/versions.toml
> @@ -44,16 +44,16 @@ gcc = "gcc9"
> [...]
> +gcc = "gcc11"
>  
>  ["11.6"]
>  version = "11.6.1"
>  url = "https://developer.download.nvidia.com/compute/cuda/11.6.1/local_installers/cuda_11.6.1_510.47.03_linux.run"
>  sha256 = "sha256-qyGa/OALdCABEyaYZvv/derQN7z8I1UagzjCaEyYTX4="
> -gcc = "gcc10" # can bump to 11 along with stdenv.cc
> +gcc = "gcc11"

Ah ok this is another gcc11 failure then. cc @fabianhjr
