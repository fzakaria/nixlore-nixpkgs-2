From: "croissong" <croissong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages using NIXOS_OZONE_WL need wayland dep.
Date: Mon, 19 Dec 2022 08:42:12 +0000
Message-ID: <206744.c1357291223@nixpkgs.nixlore.dev>
In-Reply-To: <206744@nixpkgs.nixlore.dev>
References: <206744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206744#issuecomment-1357291223
X-GitHub-Login: croissong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone have an overlay fix for slack?
I tried 
```nix
slack = super.slack.overrideAttrs (old: {
      rpath =
        super.lib.makeLibraryPath [
          ...
          super.wayland
```
but that doesn't seem to work.
