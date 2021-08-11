From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix libnvidia-container when running x-server on intel
Date: Wed, 11 Aug 2021 10:48:37 +0000
Message-ID: <132655.rc686715812@nixpkgs.nixlore.dev>
In-Reply-To: <132655.rc684844058@nixpkgs.nixlore.dev>
References: <132655@nixpkgs.nixlore.dev> <132655.rc684844058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132655#discussion_r686715812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix
> @@ -7,6 +7,7 @@
>  , libseccomp
>  , rpcsvc-proto
>  , libtirpc
> +, linuxPackages

I think we want to use nvidia_x11 as an input and set it to linuxPackages.nvidia_x11 in callPackage.
