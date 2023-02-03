From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-layer-shell: fix cross compilation
Date: Fri, 03 Feb 2023 21:51:44 +0000
Message-ID: <211502.c1416445151@nixpkgs.nixlore.dev>
In-Reply-To: <211502@nixpkgs.nixlore.dev>
References: <211502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211502#issuecomment-1416445151
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 211502` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages built:

- avizo
- eww-wayland
- greetd.gtkgreet
- gtk-layer-shell
- gtklock
- nwg-bar
- nwg-dock
- nwg-drawer
- nwg-launchers
- nwg-menu
- nwg-panel
- nwg-wrapper
- sirula
- swaynotificationcenter
- swaysettings
- waybar
- wayfire
- wayfirePlugins.wf-shell (wayfireApplications-unwrapped.wayfirePlugins.wf-shell)
- wayfireApplications-unwrapped.wcm
- wcm
- wlogout

On cross-compilation, `.#pkgsCross.aarch64-multiplatform.gtk-layer-shell` builds just fine.
