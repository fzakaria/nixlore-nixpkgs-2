From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-assistant: init at 1.8
Date: Wed, 09 Aug 2023 22:47:46 +0000
Message-ID: <245930.rc1289329868@nixpkgs.nixlore.dev>
In-Reply-To: <245930.rc1288326805@nixpkgs.nixlore.dev>
References: <245930@nixpkgs.nixlore.dev> <245930.rc1288326805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245930#discussion_r1289329868
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btrfs-assistant/default.nix b/pkgs/tools/misc/btrfs-assistant/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, pkg-config
> +, qtbase
> +, qtsvg
> +, qttools
> +, snapper
> +, util-linux
> +, wrapQtAppsHook
> +, enableSnapper ? false

There is also the issue that snapper (according to you) works on filesystem block level and for Btrfs only, whereas Nix/NixOS works at the filesystem file level.

Different tools for different purposes, despite similar.
