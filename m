From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Xfce updates
Date: Mon, 09 Aug 2021 02:18:27 +0000
Message-ID: <133192.c894912369@nixpkgs.nixlore.dev>
In-Reply-To: <133192@nixpkgs.nixlore.dev>
References: <133192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133192#issuecomment-894912369
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133192` at d6907765 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- xfce.catfish
- xfce.mousepad
- xfce.xfce4-sensors-plugin (xfce.xfce4_sensors_plugin)

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:366:7:
```
    |
366 |       value = f name (catAttrs name sets);
    |       ^
```
--------

Result of `nixpkgs-review pr 133192` at d6907765 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- xfce.catfish
- xfce.mousepad
- xfce.xfce4-sensors-plugin (xfce.xfce4_sensors_plugin)
