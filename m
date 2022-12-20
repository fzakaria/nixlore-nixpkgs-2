From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages using NIXOS_OZONE_WL need wayland dep.
Date: Tue, 20 Dec 2022 07:50:18 +0000
Message-ID: <206744.c1358960638@nixpkgs.nixlore.dev>
In-Reply-To: <206744@nixpkgs.nixlore.dev>
References: <206744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206744#issuecomment-1358960638
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone have an overlay fix for slack? I tried
> 
> ```nix
> slack = super.slack.overrideAttrs (old: {
>       rpath =
>         super.lib.makeLibraryPath [
>           ...
>           super.wayland
> ```
> 
> but that doesn't seem to work.

Why not fix this in nixpkgs instead?
