From: "kxxt" <kxxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-*: change binary name and desktop entry
Date: Sat, 06 Jan 2024 01:07:53 +0000
Message-ID: <235912.rc1443550693@nixpkgs.nixlore.dev>
In-Reply-To: <235912.rc1438953469@nixpkgs.nixlore.dev>
References: <235912@nixpkgs.nixlore.dev> <235912.rc1438953469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235912#discussion_r1443550693
X-GitHub-Login: kxxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -36,6 +36,8 @@
> 
>  - `fileSystems.<name>.autoResize` now uses `systemd-growfs` to resize the file system online in stage 2. This means that `f2fs` and `ext2` can no longer be auto resized, while `xfs` and `btrfs` now can be.
> 
> +- The executable file names for `firefox-devedition`, `firefox-beta`, `firefox-esr` now matches their package names, which is consistent with the `firefox-*-bin` packages. The desktop entries are also updated so that you can have mulitple editions of firefox in your app launcher.
> +

Done
