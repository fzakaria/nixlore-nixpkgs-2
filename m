From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containerd: Add nerdctl rootless support
Date: Fri, 04 Nov 2022 11:58:11 +0000
Message-ID: <198991.rc1013939618@nixpkgs.nixlore.dev>
In-Reply-To: <198991.rc1012852907@nixpkgs.nixlore.dev>
References: <198991@nixpkgs.nixlore.dev> <198991.rc1012852907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198991#discussion_r1013939618
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nerdctl/default.nix b/pkgs/applications/networking/cluster/nerdctl/default.nix
> @@ -4,6 +4,14 @@
>  , makeWrapper
>  , installShellFiles
>  , buildkit
> +, libselinux

I'm guessing because of this

https://github.com/containerd/nerdctl/blob/main/extras/rootless/containerd-rootless.sh#L102-L109

But we can probably leave that to be picked up at runtime
