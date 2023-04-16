From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfs:_2.1.9_=E2=86=92_2.1.10?=
Date: Sun, 16 Apr 2023 11:42:54 +0000
Message-ID: <226230.rc1167866202@nixpkgs.nixlore.dev>
In-Reply-To: <226230.patch.4d03dc7194eb@nixpkgs.nixlore.dev>
References: <226230@nixpkgs.nixlore.dev> <226230.patch.4d03dc7194eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226230#discussion_r1167866202
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -227,42 +227,25 @@ in {
>      latestCompatibleLinuxPackages = linuxPackages_6_1;
>  
>      # this package should point to the latest release.
> -    version = "2.1.9";
> +    version = "2.1.10";
>  
> -    sha256 = "RT2ijcXhdw5rbz1niDjrqg6G/uOjyrJiTlS4qijiWqc=";
> +    sha256 = "sha256-ZREe6r7Z8JPj6dEmJesU1hVFwegx0J5CYeZ2b4draKY=";

I think the latest compatible can be bumped to 6.2, right? [According to the release](https://github.com/openzfs/zfs/releases/tag/zfs-2.1.10)
