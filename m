From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix libnvidia-container when running x-server on intel
Date: Mon, 30 May 2022 16:06:48 +0000
Message-ID: <132655.rc884963569@nixpkgs.nixlore.dev>
In-Reply-To: <132655.patch.903591e10e23@nixpkgs.nixlore.dev>
References: <132655@nixpkgs.nixlore.dev> <132655.patch.903591e10e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132655#discussion_r884963569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix
> @@ -61,6 +62,7 @@ stdenv.mkDerivation rec {
>      patch -p0 < ${modprobePatch}
>      touch nvidia-modprobe-${modprobeVersion}/.download_stamp
>      popd
> +<<<<<<< HEAD

```suggestion
```
