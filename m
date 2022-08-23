From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Tue, 23 Aug 2022 23:10:53 +0000
Message-ID: <187960.rc953179852@nixpkgs.nixlore.dev>
In-Reply-To: <187960.rc953173781@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev> <187960.rc953173781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#discussion_r953179852
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
> @@ -1,39 +1,69 @@
> [...]
> +
> +, autoPatchelfHook
> +, stdenv
> +, zlib
> +}:
> +
> +mkYarnPackage rec {
> +  pname = "heroic-original";

In this case, I would favor naming it as `unwrapped` then, also because Lutris is the only case where it is named as original, but as you said, it uses `unwrapped` on the `all-packages.nix` file.
