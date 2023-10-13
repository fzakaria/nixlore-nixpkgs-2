From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: 4.4.2 -> 4.4.3
Date: Fri, 13 Oct 2023 16:51:04 +0000
Message-ID: <259899.rc1358508183@nixpkgs.nixlore.dev>
In-Reply-To: <259899.rc1350702581@nixpkgs.nixlore.dev>
References: <259899@nixpkgs.nixlore.dev> <259899.rc1350702581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259899#discussion_r1358508183
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/default.nix
> @@ -2,90 +2,92 @@
> [...]
> -, libpulseaudio
> -, xdg-utils
>  , electron_25
> +, libpulseaudio
>  , makeDesktopItem
>  , nix-update-script
> +, pipewire
> +, python3

Arguments should be listed in the order they are used, with the exception of `lib`, which always goes first.

https://nixos.org/manual/nixpkgs/stable/#sec-syntax
