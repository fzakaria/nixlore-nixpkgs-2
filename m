From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: add armv7 to supported platforms
Date: Tue, 22 Aug 2023 03:41:06 +0000
Message-ID: <250662.c1687368430@nixpkgs.nixlore.dev>
In-Reply-To: <250662@nixpkgs.nixlore.dev>
References: <250662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250662#issuecomment-1687368430
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like support for building armv7l was first added in https://github.com/openzfs/zfs/commit/6723d1110f6daf93be93db74d5ea9f6b64c9bce5, which was first tagged in https://github.com/openzfs/zfs/releases/tag/zfs-2.2.0-rc1.

But nixpkgs ships `2.1.13` as unstable

https://github.com/NixOS/nixpkgs/blob/07d3a71333d39a71b45530882275c2ea92fa7809/pkgs/os-specific/linux/zfs/unstable.nix#L26

and `2.1.12` as stable

https://github.com/NixOS/nixpkgs/blob/07d3a71333d39a71b45530882275c2ea92fa7809/pkgs/os-specific/linux/zfs/stable.nix#L21

Was support backported to `2.1.x`?
