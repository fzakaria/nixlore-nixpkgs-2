From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [20.09] Build some KDE Applications with Qt 5.15
Date: Sun, 27 Sep 2020 17:16:57 +0000
Message-ID: <98657.rc495594506@nixpkgs.nixlore.dev>
In-Reply-To: <98657.patch.8209ea2b95c0@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev> <98657.patch.8209ea2b95c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657#discussion_r495594506
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tellico/default.nix b/pkgs/applications/misc/tellico/default.nix
> @@ -53,7 +52,7 @@ mkDerivation rec {
>      exempi
>      extra-cmake-modules
>      libcdio
> -    kdeApplications.libkcddb
> +    libkcddb

```
$ nix-env -f /home/jon/.cache/nixpkgs-review/pr-98657-1/nixpkgs -qaP --xml --out-path --show-trace --meta
error: while evaluating 'callPackageWith' at /home/jon/.cache/nixpkgs-review/pr-98657-1/nixpkgs/lib/customisation.nix:117:35, called from /home/jon/.cache/nixpkgs-review/pr-98657-1/nixpkgs/pkgs/top-level/all-packages.nix:27371:13:
while evaluating 'makeOverridable' at /home/jon/.cache/nixpkgs-review/pr-98657-1/nixpkgs/lib/customisation.nix:67:24, called from /home/jon/.cache/nixpkgs-review/pr-98657-1/nixpkgs/lib/customisation.nix:121:8:
undefined variable 'libkcddb' at /home/jon/.cache/nixpkgs-review/pr-98657-1/nixpkgs/pkgs/applications/misc/tellico/default.nix:55:5
```
