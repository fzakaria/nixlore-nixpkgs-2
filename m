From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfs:_2.1.9_=E2=86=92_2.1.11?=
Date: Sun, 23 Apr 2023 20:30:46 +0000
Message-ID: <227279.rc1174639471@nixpkgs.nixlore.dev>
In-Reply-To: <227279.patch.abd2c4409710@nixpkgs.nixlore.dev>
References: <227279@nixpkgs.nixlore.dev> <227279.patch.abd2c4409710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227279#discussion_r1174639471
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -250,19 +256,11 @@ in {
>      # IMPORTANT: Always use a tagged release candidate or commits from the
>      # zfs-<version>-staging branch, because this is tested by the OpenZFS
>      # maintainers.
> -    version = "2.1.10-staging-2023-03-15";
> -    rev = "a5c469c5f380b09705ad0bee15e2ca7a5f78213c";
> +    version = "2.1.12-staging-2023-04-18";

I just realized that the unstable bump was not correctly separated in another commit, but so be it, let's not do this next time
