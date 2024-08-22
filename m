From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Thu, 22 Aug 2024 10:10:15 +0000
Message-ID: <214906.c2304285164@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#issuecomment-2304285164
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `hyprland` is another impacted package:
> 
> ```
> $ nix build --no-link -f. -L hyprland
> ...
> hyprland> cd /build/source && hyprwayland-scanner --wayland-enums //nix/store/k3wz91y35macps9c811s68z207vxymc7-wayland-1.23.0/share/wayland/wayland.xml /build/source/protocols/
> hyprland> Couldn't load proto
> ```

This is the same issue as it was in https://github.com/hyprwm/aquamarine/pull/55. I sent a PR at https://github.com/hyprwm/Hyprland/pull/7467.

nixpkgs PR at https://github.com/NixOS/nixpkgs/pull/336512
