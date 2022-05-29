From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 21:15:14 +0000
Message-ID: <175128.rc884325126@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884325126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,147 @@
> [...]
>  $ sudo -i
>  ```
> -If you downloaded the graphical ISO image, you can run `systemctl
> -start display-manager` to start the desktop environment. If you want
> -to continue on the terminal, you can use `loadkeys` to switch to your
> -preferred keyboard layout. (We even provide neo2 via `loadkeys de
> -neo`!)
> +You can use `loadkeys` to switch to your preferred keyboard layout.

Is there a difference to setxkbmap?
