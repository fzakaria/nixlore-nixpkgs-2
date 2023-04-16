From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfs:_2.1.9_=E2=86=92_2.1.10?=
Date: Sun, 16 Apr 2023 13:50:22 +0000
Message-ID: <226230.rc1167928821@nixpkgs.nixlore.dev>
In-Reply-To: <226230.patch.4d03dc7194eb@nixpkgs.nixlore.dev>
References: <226230@nixpkgs.nixlore.dev> <226230.patch.4d03dc7194eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226230#discussion_r1167928821
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -250,19 +259,11 @@ in {
>      # IMPORTANT: Always use a tagged release candidate or commits from the
>      # zfs-<version>-staging branch, because this is tested by the OpenZFS
>      # maintainers.
> -    version = "2.1.10-staging-2023-03-15";
> -    rev = "a5c469c5f380b09705ad0bee15e2ca7a5f78213c";
> +    version = "zfs-2.1.11-staging-2023-04-13";

I'm curious, why are you prefixing the version here?
