From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.steam: add udev rules
Date: Wed, 23 Dec 2020 17:21:41 +0000
Message-ID: <107481.c750396652@nixpkgs.nixlore.dev>
In-Reply-To: <107481@nixpkgs.nixlore.dev>
References: <107481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107481#issuecomment-750396652
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild` will fail with references to `/bin/sh` so I removed it:
```
building '/nix/store/k7zjarrgjky5zfk5rijcf9zismxr84qj-steam-fhs.drv'...
/nix/store/b2v15xav7j99mjnnsa2z1s560pirx8jy-udev-rules/60-steam-input.rules (originally from /nix/store/nximr7yyyaaswj0z1lk2pf9cy9bczdvm-steam-original-1.0.0.68/etc/udev/rules.d/60-steam-input.rules) contains references to /bin/sh and /bin/sh.
```
