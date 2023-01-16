From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: fix broken interpreter after recent update
Date: Mon, 16 Jan 2023 21:07:41 +0000
Message-ID: <209844.c1384550514@nixpkgs.nixlore.dev>
In-Reply-To: <209844@nixpkgs.nixlore.dev>
References: <209844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209844#issuecomment-1384550514
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
> file -L $(which gitkraken)
/run/current-system/sw/bin/gitkraken: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.10.0, not stripped
```
