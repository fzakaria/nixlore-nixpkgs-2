From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium seems blurry since 81 -> 83 update
Date: Mon, 15 Jun 2020 08:23:55 +0000
Message-ID: <89512.c643981063@nixpkgs.nixlore.dev>
In-Reply-To: <89512@nixpkgs.nixlore.dev>
References: <89512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89512#issuecomment-643981063
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I have the same issue since upgrading to Chromium 83.0.4103.97. My `window.devicePixelRatio` value is exactly `1.0026346445083618`, as well. I'm using Xorg with GDM as display manager and StumpWM as window manager. For comparison, here's my equivalent `xdpyinfo` output:

```
$ nix-shell -p xorg.xdpyinfo --command xdpyinfo | grep -B2 resolution
screen #0:
  dimensions:    4480x1440 pixels (1182x380 millimeters)
  resolution:    96x96 dots per inch
```
