From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfsUnstable:_2.1.6_=E2=86=92_2.1.7-staging?=
Date: Wed, 26 Oct 2022 13:31:53 +0000
Message-ID: <197898.rc1005687883@nixpkgs.nixlore.dev>
In-Reply-To: <197898.patch.d89cbdcbe438@nixpkgs.nixlore.dev>
References: <197898@nixpkgs.nixlore.dev> <197898.patch.d89cbdcbe438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197898#discussion_r1005687883
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -227,17 +228,17 @@ in {
> [...]
> 
>      # this package should point to a version / git revision compatible with the latest kernel release
>      # IMPORTANT: Always use a tagged release candidate or commits from the
>      # zfs-<version>-staging branch, because this is tested by the OpenZFS
>      # maintainers.
> -    version = "2.1.6";
> -    # rev = "0000000000000000000000000000000000000000";
> +    version = "2.1.7";

Personally I don't mind, because `version` doesn't really have a meaning beyond the store path name, but some people prefer this
```suggestion
    version = "unstable-2021-10-21";
```
or maybe this might also be a good middle ground
```suggestion
    version = "2.1.7-staging-2021-10-21";
```
