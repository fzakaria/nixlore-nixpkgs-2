From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix libnvidia-container when running x-server on intel
Date: Fri, 24 Sep 2021 10:53:42 +0000
Message-ID: <132655.rc715514331@nixpkgs.nixlore.dev>
In-Reply-To: <132655.rc715422350@nixpkgs.nixlore.dev>
References: <132655@nixpkgs.nixlore.dev> <132655.rc715422350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132655#discussion_r715514331
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix
> @@ -7,6 +7,7 @@
>  , libseccomp
>  , rpcsvc-proto
>  , libtirpc
> +, nvidia_x11

yap. that option is on. 
I think I had mentioned previously in another issue (https://github.com/NixOS/nixpkgs/issues/131608) that I would very much welcome if somebody managed to generate the missing /run/nvidia-docker/bin symlinks. I myself did not find how to do it in the code..
