From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorg.fontbhlucidatypewriter100dpi: gentoo says it's public domain, nixpkgs says it's unfree - who's right?
Date: Mon, 28 Sep 2020 14:24:52 +0000
Message-ID: <99014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99014
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the following error

```
error: Package ‘font-bh-lucidatypewriter-100dpi-1.0.3’ in /home/maciej/Projekte/nixpkgsv/pkgs/servers/x11/xorg/default.nix:241 has an unfree license (‘unfree’), refusing to evaluate.
```

xorg/overrides.nix says it's unfree

```
    # unfree, possibly not redistributable
    unfree = [
      # no license, just a copyright notice
      "fontbhlucidatypewriter100dpi"
      "fontbhlucidatypewriter75dpi"
      "fontdaewoomisc"

      # unclear license, "permission to use"?
      "fontjismisc"
    ];
```

gentoo package says it's public domain

https://packages.gentoo.org/packages/media-fonts/font-bh-lucidatypewriter-100dpi

Now the question is: Which one is correct? Should we just "go with the flow"?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99014
