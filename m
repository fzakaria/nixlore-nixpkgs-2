From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: 2.0.4 -> 2.0.6-rc1
Date: Sun, 14 Mar 2021 13:46:49 +0000
Message-ID: <115310.c798910196@nixpkgs.nixlore.dev>
In-Reply-To: <115310@nixpkgs.nixlore.dev>
References: <115310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115310#issuecomment-798910196
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Partial Review per https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-package-updates

##### Reviewed points

- [x] package build on *x86-64*
- [ ] all depending packages build

More:

- [x] booted *x86-64 gpt/bios* system
- [x] booted *x86-64 gpt/efi* system

##### Comments

* Tested after rebasing the pull request's branch 3105075b87cd65f74029eeed5dd0b25f81352f5e on top of current nixos-unstable, that is still 916ee862e87ac5ee2439f2fb7856386b4dc906ae.
* The error message about missing "share/locale" is still visible when the bootloader gets installed.  I have the impression that `--enable-nls` was already implied before it got set explicitely, so the new commit probably has no effect at all.
