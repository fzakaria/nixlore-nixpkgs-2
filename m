From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix libnvidia-container when running x-server on intel
Date: Fri, 24 Sep 2021 09:17:41 +0000
Message-ID: <132655.rc715453380@nixpkgs.nixlore.dev>
In-Reply-To: <132655.rc715422350@nixpkgs.nixlore.dev>
References: <132655@nixpkgs.nixlore.dev> <132655.rc715422350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132655#discussion_r715453380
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

Thank you for raising your concerns! I was quite sure that my solution was not the ideal one :). 

We could add a comment to the source code, manifesting your concerns?

For myself, I am happy to have a running solution for this problem and think others might be too maybe
