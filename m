From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php: configure error - your system does not support systemd
Date: Fri, 12 Jun 2020 17:44:27 +0000
Message-ID: <90202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90202
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Error build php packages.

**To Reproduce**
Steps to reproduce the behavior:
Run `nix-build -I nixpkgs=channel:nixos-unstable-small -A php72.unwrapped`

**Notify maintainers**
@NixOS/php 

Build error occurs after this PR #89388

Build log:
```
checking for select... yes
checking for apparmor... no
checking for sd_notify in -lsystemd-daemon... no
checking systemd/sd-daemon.h usability... yes
checking systemd/sd-daemon.h presence... yes
checking for systemd/sd-daemon.h... yes
configure: error: Your system does not support systemd.
builder for '/nix/store/k3h2hj6vhn93r2v9slbj3nd3fyzsv7ny-php-7.2.29.drv' failed with exit code 1
error: build of '/nix/store/k3h2hj6vhn93r2v9slbj3nd3fyzsv7ny-php-7.2.29.drv' failed

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90202
