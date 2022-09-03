From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Sat, 03 Sep 2022 22:51:43 +0000
Message-ID: <187960.rc962209772@nixpkgs.nixlore.dev>
In-Reply-To: <187960.rc953173781@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev> <187960.rc953173781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#discussion_r962209772
X-GitHub-Login: SuperSandro2000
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

Yes, using ``unwrapped`` here would be the standard way I would choose, too.
