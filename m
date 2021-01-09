From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] nvidia-docker/podman: refactor nvidia container runtime support
Date: Sat, 09 Jan 2021 17:28:40 +0000
Message-ID: <108862.rc554451153@nixpkgs.nixlore.dev>
In-Reply-To: <108862.rc554445666@nixpkgs.nixlore.dev>
References: <108862@nixpkgs.nixlore.dev> <108862.rc554445666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108862#discussion_r554451153
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix
> @@ -7,6 +7,8 @@
>  , libseccomp
>  , rpcsvc-proto
>  , libtirpc
> +, makeWrapper
> +

It doesn't look like I can commit this change because GH's UI thinks there were no changes. What change were you suggesting here?
