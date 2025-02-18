From: "glwbr" <glwbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_'=C3=A7'_character_does_not_work_anymore_on_"US,_intl.,_wit?= =?utf-8?q?h_dead_keys"_keyboard_layout?=
Date: Tue, 18 Feb 2025 15:49:30 +0000
Message-ID: <239415.c2666114915@nixpkgs.nixlore.dev>
In-Reply-To: <239415@nixpkgs.nixlore.dev>
References: <239415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239415#issuecomment-2666114915
X-GitHub-Login: glwbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I always used this in my configuration and seems to works fine:
> 
> https://github.com/thiagokokada/nix-configs/blob/a00e8aa50e6e5786e1d533389c100aca41800417/modules/nixos/desktop/locale.nix#L12-L14
> 
> Keep in mind that I use `us-intl` instead and don't care too much about the dead keys (e.g.: Alt Gr).
> 
> Edit: this works fine for both X11 (i3) and Wayland (Hyprland/Sway).

Changing the `LC_CTYPE` worked for me `´ + c`
