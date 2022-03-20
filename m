From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtoxcore: 0.2.13 -> 0.2.17
Date: Sun, 20 Mar 2022 23:18:41 +0000
Message-ID: <165007.c1073370484@nixpkgs.nixlore.dev>
In-Reply-To: <165007@nixpkgs.nixlore.dev>
References: <165007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165007#issuecomment-1073370484
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:

```
builder for '/nix/store/0qqrw8h5d6rcfnpx0d6kf8ayxhq1pim8-tuntox-0.0.10.drv' failed with exit code 2; last 10 log lines:
  /nix/store/x2zbyl2l4xayv4d5is0b31plfq8xjjym-binutils-2.35.2/bin/ld: /build/source/client.c:438: undefined reference to `tox_friend_send_lossless_packet'
  /nix/store/x2zbyl2l4xayv4d5is0b31plfq8xjjym-binutils-2.35.2/bin/ld: /build/source/client.c:351: undefined reference to `tox_friend_add'
  /nix/store/x2zbyl2l4xayv4d5is0b31plfq8xjjym-binutils-2.35.2/bin/ld: /build/source/client.c:376: undefined reference to `tox_friend_get_connection_status'
  /nix/store/x2zbyl2l4xayv4d5is0b31plfq8xjjym-binutils-2.35.2/bin/ld: /build/source/client.c:399: undefined reference to `tox_friend_delete'
  /nix/store/x2zbyl2l4xayv4d5is0b31plfq8xjjym-binutils-2.35.2/bin/ld: gitversion.o: in function `print_version':
  /build/source/gitversion.c:8: undefined reference to `tox_version_patch'
  /nix/store/x2zbyl2l4xayv4d5is0b31plfq8xjjym-binutils-2.35.2/bin/ld: /build/source/gitversion.c:8: undefined reference to `tox_version_minor'
  /nix/store/x2zbyl2l4xayv4d5is0b31plfq8xjjym-binutils-2.35.2/bin/ld: /build/source/gitversion.c:8: undefined reference to `tox_version_major'
  collect2: error: ld returned 1 exit status
  make: *** [Makefile:35: tuntox] Error 1
```
