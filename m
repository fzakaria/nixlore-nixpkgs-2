From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Find stable urls for lxd container tests
Date: Wed, 09 Sep 2020 00:01:34 +0000
Message-ID: <97484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97484
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please find stable urls for the lxd container tests

https://github.com/NixOS/nixpkgs/blob/6aeccf3bcbb02c6f31b56a942017e45d52a87cb0/nixos/tests/lxd.nix#L10

these fail to download now and are causing test failures:

```
trying https://uk.images.linuxcontainers.org/images/alpine/3.11/i386/default/20200608_13:00/lxd.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://uk.images.linuxcontainers.org/images/alpine/3.11/i386/default/20200608_13:00/rootfs.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
created 5239 symlinks in user environment
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download lxd.tar.xz from any mirror
```

cc @Patryk27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97484
