From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak ghcide
Date: Tue, 15 Dec 2020 16:36:52 +0000
Message-ID: <106897.rc543500958@nixpkgs.nixlore.dev>
In-Reply-To: <106897.rc542369073@nixpkgs.nixlore.dev>
References: <106897@nixpkgs.nixlore.dev> <106897.rc542369073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106897#discussion_r543500958
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -100383,7 +100383,6 @@ self: {
>         license = stdenv.lib.licenses.asl20;
>         hydraPlatforms = stdenv.lib.platforms.none;
>         maintainers = with stdenv.lib.maintainers; [ maralorn ];
> -       broken = true;

shake-bench is used only for benchmarking iirc
