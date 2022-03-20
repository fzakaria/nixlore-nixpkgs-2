From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Sun, 20 Mar 2022 10:21:49 +0000
Message-ID: <155044.c1073218448@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1073218448
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed: https://github.com/nixos/nixpkgs/blob/master/pkgs/desktops/gnome/core/gdm/fix-paths.patch. Wow, this is pretty stupid.

The only way to override it without rebuilding a whole lot of packages is
`system.replaceRuntimeDependencies`, but it's far from ideal.
