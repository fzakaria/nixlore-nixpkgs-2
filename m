From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-compose2: init at 2.0.1
Date: Tue, 12 Oct 2021 18:05:48 +0000
Message-ID: <141366.rc727376381@nixpkgs.nixlore.dev>
In-Reply-To: <141366.patch.93ce08f883b4@nixpkgs.nixlore.dev>
References: <141366@nixpkgs.nixlore.dev> <141366.patch.93ce08f883b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141366#discussion_r727376381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -8,16 +8,16 @@ rec {
> [...]
> -      , tiniRev, tiniSha256, buildxSupport ? true
> +      , tiniRev, tiniSha256, buildxSupport ? true, composeSupport ? true
>        # package dependencies
>        , stdenv, fetchFromGitHub, buildGoPackage
>        , makeWrapper, installShellFiles, pkg-config, glibc
>        , go-md2man, go, containerd_1_4, runc, docker-proxy, tini, libtool
> -      , sqlite, iproute2, lvm2, systemd, docker-buildx
> +      , sqlite, iproute2, lvm2, systemd, docker-buildx, docker-compose2

```suggestion
      , sqlite, iproute2, lvm2, systemd, docker-buildx, docker-compose_2
```
