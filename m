From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Fri, 01 Sep 2023 09:19:40 +0000
Message-ID: <238392.rc1312791783@nixpkgs.nixlore.dev>
In-Reply-To: <238392.rc1311535354@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.rc1311535354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1312791783
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/wrapper.nix b/pkgs/games/xash3d/wrapper.nix
> @@ -0,0 +1,59 @@
> [...]
> +, makeDesktopItem
> +, symlinkJoin
> +, hlsdk
> +, xash3d-unwrapped
> +, name # codename, normally matches gamedir
> +, fullname # the human readable name (e.g. "Half-Life: Opposing Force")
> +, gamedir ? name # the name of the directory containing game data (e.g. "gearbox")
> +, basedir ? "$HOME/.local/share/xash3d"

Yes I had thought about setting it with nix but this is probably better
