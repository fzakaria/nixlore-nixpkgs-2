From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfs:_2.1.9_=E2=86=92_2.1.10?=
Date: Sun, 16 Apr 2023 11:49:20 +0000
Message-ID: <226230.rc1167876690@nixpkgs.nixlore.dev>
In-Reply-To: <226230.rc1167859944@nixpkgs.nixlore.dev>
References: <226230@nixpkgs.nixlore.dev> <226230.rc1167859944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226230#discussion_r1167876690
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -227,42 +227,25 @@ in {
> [...]
> +    sha256 = "sha256-ZREe6r7Z8JPj6dEmJesU1hVFwegx0J5CYeZ2b4draKY=";
>    };
> 
>    zfsUnstable = common {
>      # check the release notes for compatible kernels
> -    # NOTE:
> -    #   zfs-2.1.9<=x<=2.1.10 is broken with aarch64-linux-6.2
> -    #   for future releases, please delete this condition.

Hm yea I see that now. And I'm still getting that build error with this PR and linux 6.2, on both `zfs` and `zfsUnstable`
