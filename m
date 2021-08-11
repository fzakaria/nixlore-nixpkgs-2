From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix libnvidia-container when running x-server on intel
Date: Wed, 11 Aug 2021 14:24:03 +0000
Message-ID: <132655.rc686882709@nixpkgs.nixlore.dev>
In-Reply-To: <132655.rc684844058@nixpkgs.nixlore.dev>
References: <132655@nixpkgs.nixlore.dev> <132655.rc684844058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132655#discussion_r686882709
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix
> @@ -7,6 +7,7 @@
>  , libseccomp
>  , rpcsvc-proto
>  , libtirpc
> +, linuxPackages

I just noticed that nvidia_x11 is passed a lot via this mechanism so I just copied it.
