From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: 4.4.2 -> 4.4.3
Date: Mon, 09 Oct 2023 18:59:08 +0000
Message-ID: <259899.rc1350702581@nixpkgs.nixlore.dev>
In-Reply-To: <259899.patch.f04ac6e5185c@nixpkgs.nixlore.dev>
References: <259899@nixpkgs.nixlore.dev> <259899.patch.f04ac6e5185c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259899#discussion_r1350702581
X-GitHub-Login: huantianad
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

just noticed this, has the convention for argument order changed from order of usage to alphabetical?
