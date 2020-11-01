From: "Guest0x0" <Guest0x0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Updating home-manager in 20.09
Date: Sun, 01 Nov 2020 03:12:24 +0000
Message-ID: <102313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102313
X-GitHub-Login: Guest0x0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Currently the home-manager expression in 20.09 is still in version 20.03.
However, it seems that some breaking changes in 20.09 would [cause trouble](https://github.com/nix-community/home-manager/issues/1479) with older versions of home-manager.
While in the unstable channel, the home-manager expression is already updated to 20.09.
It should be desirable to keep the version of home manager synced with its channel.

### Steps to reproduce
Using NixOS 20.09 with a home-manager installation from nixpkgs, e.g.
```nix
environment.systemPackages = [ home-manager ];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102313
