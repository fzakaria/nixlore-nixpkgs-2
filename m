From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-assistant: init at 1.8
Date: Wed, 09 Aug 2023 22:57:19 +0000
Message-ID: <245930.rc1289335313@nixpkgs.nixlore.dev>
In-Reply-To: <245930.rc1288326805@nixpkgs.nixlore.dev>
References: <245930@nixpkgs.nixlore.dev> <245930.rc1288326805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245930#discussion_r1289335313
X-GitHub-Login: khaneliman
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

Yeah, true. I went through and tested setting up snapper because I remembered a few use cases I had for it before.
