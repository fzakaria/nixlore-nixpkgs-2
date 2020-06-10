From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setzer: init at 0.2.8
Date: Wed, 10 Jun 2020 22:04:29 +0000
Message-ID: <90047.c642291675@nixpkgs.nixlore.dev>
In-Reply-To: <90047@nixpkgs.nixlore.dev>
References: <90047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90047#issuecomment-642291675
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, you have to install a theme globally: `nix-env -iA nixos.hicolor-icon-theme`. The [manual](https://nixos.org/nixpkgs/manual/#ssec-gnome-packaging) seems to confirm:

> For that reason, we leave the installation of icon theme on the user.

I added `librsvg` to get rid of
```
Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/bullet-symbolic.svg.
```
