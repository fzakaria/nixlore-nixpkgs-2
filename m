From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: remove option removed upstream
Date: Tue, 13 Jun 2023 17:37:10 +0000
Message-ID: <237471.rc1228479763@nixpkgs.nixlore.dev>
In-Reply-To: <237471.patch.9572f21e0836@nixpkgs.nixlore.dev>
References: <237471@nixpkgs.nixlore.dev> <237471.patch.9572f21e0836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237471#discussion_r1228479763
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -38,6 +38,8 @@
> 
>  - `fileSystems.<name>.autoResize` now uses `systemd-growfs` to resize the file system online in stage 2. This means that `f2fs` and `ext2` can no longer be auto resized, while `xfs` and `btrfs` now can be.
> 
> +- `services.lemmy.settings.federation` was removed in 0.17.0 and no longer has any effect. Enabling federation is now controlled by configuring the instance's hostname.

Can you link any upstream documentation on this change? How is the instance hostname relevant to federation?
