From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry,mindustry-server: 122.1 -> 123.1
Date: Mon, 25 Jan 2021 18:03:06 +0000
Message-ID: <110793.rc563931893@nixpkgs.nixlore.dev>
In-Reply-To: <110793.patch.35eb9565959d@nixpkgs.nixlore.dev>
References: <110793@nixpkgs.nixlore.dev> <110793.patch.35eb9565959d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110793#discussion_r563931893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -30,45 +30,31 @@ let
> [...]
> +    rev = "73860909189c9c42924eb82e9b4a0eab2a4d5e1c";
> +    sha256 = "1gm3r16a539hm8jbc14mfxn7v88dv40vr7nzwmpifnz54qarkg3m";
>    };
>  
>    patches = [
>      ./0001-fix-include-path-for-SDL2-on-linux.patch
> -    # upstream fix for https://github.com/Anuken/Arc/issues/40, remove on next release
> -    (fetchpatch {

Please remove fetchpatch from inputs.
