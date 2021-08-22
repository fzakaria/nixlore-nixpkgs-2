From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.switchboard-plug-pantheon-shell: 2.8.4 -> 6.0.0
Date: Sun, 22 Aug 2021 10:07:16 +0000
Message-ID: <135202.c903244440@nixpkgs.nixlore.dev>
In-Reply-To: <135202@nixpkgs.nixlore.dev>
References: <135202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135202#issuecomment-903244440
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135202` at 86ff5ca8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- pantheon.elementary-greeter
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators

--------

Result of `nixpkgs-review pr 135202` at 86ff5ca8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- pantheon.elementary-greeter
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/desktops/pantheon/apps/switchboard-plugs/pantheon-shell/default.nix:3:65:
```
  |
3 | , gala, wingpanel, elementary-dock, switchboard, gettext, bamf, fetchpatch }:
  |                                                                 ^
```
