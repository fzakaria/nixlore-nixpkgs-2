From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Fri, 25 Dec 2020 17:45:19 +0000
Message-ID: <89793.c751275607@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-751275607
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a comment for binutils that should be included:

```
pkgs/misc/emulators/wine/base.nix:  # TODO: binutils 2.34 contains a fix for this bug, re-enable stripping once available.
pkgs/misc/emulators/wine/base.nix-  dontStrip = true;
```

Also tried this branch on my computer with systemd/gdm/gnome and seems like this branch cannot boot. It cannot start systemd-journald among other systemd services. (Exit code 127 immediately)
