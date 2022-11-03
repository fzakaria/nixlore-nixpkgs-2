From: "AkihiroSuda" <AkihiroSuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containerd: Add nerdctl rootless support
Date: Thu, 03 Nov 2022 12:47:50 +0000
Message-ID: <198991.rc1012852907@nixpkgs.nixlore.dev>
In-Reply-To: <198991.patch.066803365d5d@nixpkgs.nixlore.dev>
References: <198991@nixpkgs.nixlore.dev> <198991.patch.066803365d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198991#discussion_r1012852907
X-GitHub-Login: AkihiroSuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nerdctl/default.nix b/pkgs/applications/networking/cluster/nerdctl/default.nix
> @@ -4,6 +4,14 @@
>  , makeWrapper
>  , installShellFiles
>  , buildkit
> +, libselinux

?
