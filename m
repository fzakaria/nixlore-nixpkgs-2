From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-assistant: init at 1.8
Date: Wed, 09 Aug 2023 13:19:31 +0000
Message-ID: <245930.rc1288471333@nixpkgs.nixlore.dev>
In-Reply-To: <245930.rc1288339915@nixpkgs.nixlore.dev>
References: <245930@nixpkgs.nixlore.dev> <245930.rc1288339915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245930#discussion_r1288471333
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btrfs-assistant/default.nix b/pkgs/tools/misc/btrfs-assistant/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, wrapQtAppsHook
> +, enableSnapper ? false
> +}:
> +
> +let
> +  runtimeDeps = lib.makeBinPath ([
> +    coreutils
> +    snapper

Sorry, must've reintroduced during merge conflict resolution when squashing.
