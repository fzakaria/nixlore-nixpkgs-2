From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] skhd: 0.3.5 -> 0.3.9
Date: Mon, 31 Jul 2023 21:25:50 +0000
Message-ID: <246285.rc1279892792@nixpkgs.nixlore.dev>
In-Reply-To: <246285.rc1279889585@nixpkgs.nixlore.dev>
References: <246285@nixpkgs.nixlore.dev> <246285.rc1279889585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246285#discussion_r1279892792
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/skhd/default.nix b/pkgs/os-specific/darwin/skhd/default.nix
> @@ -1,31 +1,41 @@
> [...]
>      description = "Simple hotkey daemon for macOS";
>      homepage = "https://github.com/koekeishiya/skhd";
> -    platforms = platforms.darwin;
> -    maintainers = with maintainers; [ cmacrae lnl7 periklis ];
> -    license = licenses.mit;
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ cmacrae lnl7 periklis khaneliman];
> +    platforms = lib.platforms.darwin;

I think you should update `meta.platforms` to support Linux and Darwin.
