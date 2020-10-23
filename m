From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libinput module failing to load, wanted `GLIBC_2.32` but have `glibc 2.31`
Date: Fri, 23 Oct 2020 15:34:32 +0000
Message-ID: <101457.c715416278@nixpkgs.nixlore.dev>
In-Reply-To: <101457@nixpkgs.nixlore.dev>
References: <101457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101457#issuecomment-715416278
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be the same channel AFAIK

```bash
$ sudo nix-channel --list && echo "---" && nix-channel --list
[sudo] password for jk:
home-manager https://github.com/rycee/home-manager/archive/master.tar.gz
nixos https://nixos.org/channels/nixos-unstable
nixos-hardware https://github.com/NixOS/nixos-hardware/archive/master.tar.gz
---

$
```
