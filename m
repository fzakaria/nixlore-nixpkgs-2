From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: 20230625 -> unstable-2023-07-24
Date: Tue, 25 Jul 2023 07:24:20 +0000
Message-ID: <245305.c1649268897@nixpkgs.nixlore.dev>
In-Reply-To: <245305@nixpkgs.nixlore.dev>
References: <245305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245305#issuecomment-1649268897
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the following error:

```
building Nix...
building the system configuration...
these 11 derivations will be built:
  /nix/store/g5rrvkciyav6wb7w9m2f21d8dmqzc7pn-source.drv
  /nix/store/7a29b35cr7vwqvzp8qlnxdjcz6b7bagz-linux-firmware-unstable-2023-07-24.drv
  /nix/store/kyjjh6qgj2rcgxrfsxrf1k8r86y4kwnp-linux-firmware-unstable-2023-07-24-xz.drv
[..]
building '/nix/store/g5rrvkciyav6wb7w9m2f21d8dmqzc7pn-source.drv'...

trying https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/snapshot/linux-firmware-unstable-2023-07-24.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
error: builder for '/nix/store/g5rrvkciyav6wb7w9m2f21d8dmqzc7pn-source.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/7a29b35cr7vwqvzp8qlnxdjcz6b7bagz-linux-firmware-unstable-2023-07-24.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kyjjh6qgj2rcgxrfsxrf1k8r86y4kwnp-linux-firmware-unstable-2023-07-24-xz.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1hv4qk1grg4a29yqihryi5l7911zyjqq-firmware.drv' failed to build
[..]
```
