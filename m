From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] nvidia-docker/podman: refactor nvidia container runtime support
Date: Sat, 09 Jan 2021 16:35:36 +0000
Message-ID: <108862.rc554445666@nixpkgs.nixlore.dev>
In-Reply-To: <108862.patch.7eed27754c27@nixpkgs.nixlore.dev>
References: <108862@nixpkgs.nixlore.dev> <108862.patch.7eed27754c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108862#discussion_r554445666
X-GitHub-Login: SuperSandro2000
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

```suggestion
, makeWrapper
```
