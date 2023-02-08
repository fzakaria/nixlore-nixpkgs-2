From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torch-bin, python3Packages.torchvision-bin, python3Packages.torchaudio-bin: update cuda 11.6 -> 11.7
Date: Wed, 08 Feb 2023 09:27:06 +0000
Message-ID: <215091.rc1099867622@nixpkgs.nixlore.dev>
In-Reply-To: <215091.patch.d6be8940e0b3@nixpkgs.nixlore.dev>
References: <215091@nixpkgs.nixlore.dev> <215091.patch.d6be8940e0b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215091#discussion_r1099867622
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/prefetch.sh b/pkgs/development/python-modules/torchvision/prefetch.sh
> @@ -5,7 +5,7 @@ set -eou pipefail
>  
>  version=$1
>  
> -linux_cuda_version="cu116"

I haven't thoroughly looked at torch `-bin` packages before. Shouldn't this be synchronized with `cudaPackages.cudaVersion`? I also don't see any `autoPatchelfHook`s in `bin.nix`, so maybe I just misunderstand how this derivation works
