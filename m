From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.xserver` naming is confusing
Date: Wed, 17 Dec 2025 16:41:39 +0000
Message-ID: <94799.c3666203992@nixpkgs.nixlore.dev>
In-Reply-To: <94799@nixpkgs.nixlore.dev>
References: <94799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94799#issuecomment-3666203992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps the bare minimum is to do at least this:
> ```
> # Enable the X11 and/or Wayland windowing system.
> services.xserver.enable = true;
> Of course this is not a solution to the problem.
> ```

This by accident enables some other components which are not really xserver related and those should be moved to nixos/modules/services/misc/graphical-desktop.nix . There is not way to "enable" wayland as every program brings its own stuff.
