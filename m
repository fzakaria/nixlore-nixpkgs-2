From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 doesn't work on GNOME Wayland
Date: Wed, 07 Jul 2021 21:42:55 +0000
Message-ID: <129442.c875954629@nixpkgs.nixlore.dev>
In-Reply-To: <129442@nixpkgs.nixlore.dev>
References: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-875954629
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exporting `NIX_USER_PROFILE_DIR` and `NIX_PROFILES` worked for me:

```
sh-4.4$ export NIX_USER_PROFILE_DIR="/nix/var/nix/profiles/per-user/$USER"
sh-4.4$ export NIX_PROFILES="/run/current-system/sw /nix/var/nix/profiles/default /etc/profiles/per-user/$USER $HOME/.nix-profile"
sh-4.4$ google-chrome-stable
```

I think those variables have nothing to do with Fcitx 5, but somehow, it works :thinking:
